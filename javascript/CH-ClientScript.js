// --------------------------------------------------------------------------
// This is the javascript required for interactive data retrieval from
// the Max-based Collab-Hub (client).
// Authors: Nick Hwang, Eric Sheffield
// Contact: nickthwang@gmail.com
// Edited: 12/14/2022 by Nick Hwang
// --------------------------------------------------------------------------

const http = require("http"),
  https = require("https"),
  max = require("max-api"),
  io = require("socket.io-client"),
  createOsc = require("./CH-OSC.js"),
  rawConfig = require("./config.json");

// The space (namespace) to join, such as "hub" or "s/fancy-koala-1324". The web
// address of a space works too: "https://<server>/s/fancy-koala-1324".
const cleanNamespace = (value) => {
  const name = (typeof value === "string" ? value : "")
    .trim()
    .replace(/^https?:\/\/[^/]*/i, "") // the server is set separately
    .replace(/[?#].*$/, "")
    .replace(/^\/+|\/+$/g, "");
  // Guest spaces always have lowercase names.
  if (/^s\//i.test(name)) return name.toLowerCase().replace(/\/manage$/, "");
  return name || "hub";
};

const namespace = cleanNamespace(rawConfig.namespace);

let server =
  typeof rawConfig.server === "string" && rawConfig.server.trim() !== ""
    ? rawConfig.server.trim().replace(/\/+$/, "")
    : "http://localhost:3000";

// Ensure server has protocol
if (!/^https?:\/\//i.test(server)) {
  server = "http://" + server;
}

// The lists that Max can show: who is here, and which rooms, controls and events
// there are. The hub is asked only for these, and people can turn off the ones
// they don't use.
const LISTS = [
  "allUsers",
  "otherUsers",
  "allRoomDetails",
  "availableRooms",
  "myRooms",
  "availableControls",
  "observedControls",
  "myControls",
  "availableEvents",
  "observedEvents",
  "myEvents",
];

// Reads the lists in config.json: "all", "none", or some of the names above.
const readLists = (value) => {
  const names = (Array.isArray(value) ? value : [value])
    .filter((name) => typeof name === "string")
    .flatMap((name) => name.split(/[\s,]+/))
    .filter(Boolean);
  const unknown = names.filter(
    (name) => !LISTS.includes(name) && name !== "all" && name !== "none",
  );
  if (unknown.length > 0) {
    console.log(`Unknown lists in config.json: ${unknown.join(", ")}`);
  }
  const known = LISTS.filter((name) => names.includes(name));
  if (names.includes("all")) return new Set(LISTS);
  if (known.length === 0 && !names.includes("none")) return new Set(LISTS);
  return new Set(known);
};

const chosenLists = readLists(rawConfig.lists);

const username =
  typeof rawConfig.username === "string" ? rawConfig.username.trim() : "";
const password =
  typeof rawConfig.password === "string" ? rawConfig.password : "";
const passwordAuthEnabled = username.length > 0 && password.length > 0;

let socketUsername = username;
let authState = {
  accessToken: "",
  refreshToken: "",
  username,
  mode: "",
};

const AUTH_ERROR_PATTERN = /(token|auth|credential)/i;
const REQUEST_TIMEOUT_MS = 10000;

const emitAuthStatus = (status, detail) => {
  console.log(`[auth] ${status}: ${detail}`);
  max.outlet("authStatus", status, detail);
};

const requestJson = (urlString, method, body) =>
  new Promise((resolve, reject) => {
    const parsed = new URL(urlString);
    const payload = body ? JSON.stringify(body) : "";
    const transport = parsed.protocol === "https:" ? https : http;

    const req = transport.request(
      {
        protocol: parsed.protocol,
        hostname: parsed.hostname,
        port: parsed.port || undefined,
        path: `${parsed.pathname}${parsed.search}`,
        method,
        headers: {
          "Content-Type": "application/json",
          "Content-Length": Buffer.byteLength(payload),
        },
      },
      (res) => {
        let responseText = "";

        res.setEncoding("utf8");
        res.on("data", (chunk) => {
          responseText += chunk;
        });
        res.on("end", () => {
          let responseBody = {};
          if (responseText.trim().length > 0) {
            try {
              responseBody = JSON.parse(responseText);
            } catch (_err) {
              responseBody = { raw: responseText };
            }
          }

          resolve({
            ok: (res.statusCode || 500) >= 200 && (res.statusCode || 500) < 300,
            status: res.statusCode || 500,
            payload: responseBody,
          });
        });
      },
    );

    req.on("error", (err) => {
      // No answer, unlike an answer that says no.
      err.unreachable = true;
      reject(err);
    });
    req.setTimeout(REQUEST_TIMEOUT_MS, () =>
      req.destroy(new Error("the server did not answer")),
    );
    if (payload.length > 0) {
      req.write(payload);
    }
    req.end();
  });

// Repeats a login step until the server answers, so that a client which starts
// before its server still logs in.
const untilAnswered = async (step) => {
  for (let delay = 1000; ; delay = Math.min(delay * 2, 5000)) {
    try {
      return await step();
    } catch (err) {
      if (!err.unreachable) throw err;
      const message = err.message || err.code;
      emitAuthStatus("waiting_for_server", message);
      max.outlet("error", `connect_error: ${message}`);
      await new Promise((resolve) => setTimeout(resolve, delay));
    }
  }
};

const loginWithConfiguredCredentials = async () => {
  if (!passwordAuthEnabled) {
    return null;
  }

  const result = await requestJson(`${server}/api/v1/auth/login`, "POST", {
    username,
    password,
  });

  if (
    !result.ok ||
    !result.payload.accessToken ||
    !result.payload.refreshToken
  ) {
    const message =
      result.payload.error || `Login failed with status ${result.status}.`;
    throw new Error(message);
  }

  authState = {
    accessToken: result.payload.accessToken,
    refreshToken: result.payload.refreshToken,
    username,
    mode: "password",
  };
  socketUsername = username;
  emitAuthStatus("login_ok", username);
  return authState;
};

const createGuestSession = async () => {
  const payload = {};
  if (username.length > 0) {
    payload.username = username;
  }

  const result = await requestJson(
    `${server}/api/v1/auth/guest`,
    "POST",
    payload,
  );

  if (!result.ok) {
    if (result.status === 404) {
      emitAuthStatus(
        "guest_unavailable",
        "Server does not support guest auth.",
      );
      return null;
    }

    const message =
      result.payload.error ||
      `Guest login failed with status ${result.status}.`;
    throw new Error(message);
  }

  if (!result.payload.accessToken || !result.payload.refreshToken) {
    throw new Error("Guest login did not return session tokens.");
  }

  authState = {
    accessToken: result.payload.accessToken,
    refreshToken: result.payload.refreshToken,
    username: result.payload.username || username || "guest",
    mode: "guest",
  };
  socketUsername = authState.username;
  emitAuthStatus("guest_ok", authState.username);
  return authState;
};

const establishInitialSession = async () => {
  if (passwordAuthEnabled) {
    return loginWithConfiguredCredentials();
  }

  return createGuestSession();
};

const refreshSocketSession = async () => {
  if (!authState.refreshToken) {
    return false;
  }

  const result = await requestJson(`${server}/api/v1/auth/refresh`, "POST", {
    refreshToken: authState.refreshToken,
  });

  if (
    !result.ok ||
    !result.payload.accessToken ||
    !result.payload.refreshToken
  ) {
    return false;
  }

  authState = {
    accessToken: result.payload.accessToken,
    refreshToken: result.payload.refreshToken,
    username: authState.username,
    mode: authState.mode,
  };
  emitAuthStatus(
    authState.mode === "guest" ? "refresh_guest_ok" : "refresh_ok",
    authState.username,
  );
  return true;
};

// Why the server refused this space, or "" for any other connection problem.
// The client does not try again by itself after a refusal.
const refusalReason = (err) => {
  const message = String((err && err.message) || "");
  if (message === "Invalid namespace") return "No such space on this server";
  return err && err.data && err.data.code ? message : "";
};

const applySocketAuth = (socket) => {
  socket.io.opts.query = { username: socketUsername };
  // Asks the hub whether it takes several controls in one message.
  socket.auth = { controlsTogether: true, lists: [...chosenLists] };
  if (authState.accessToken) socket.auth.token = authState.accessToken;
};

const bootstrapSocketConnection = async (socket) => {
  try {
    if (!authState.accessToken) {
      await untilAnswered(establishInitialSession);
    }
  } catch (err) {
    const message = err && err.message ? err.message : String(err);
    emitAuthStatus("login_failed", message);
    max.outlet("error", `login_failed: ${message}`);
  }

  if (!authState.accessToken) {
    emitAuthStatus(
      "anonymous_fallback",
      socketUsername ||
        "No credentials supplied; using anonymous socket connection.",
    );
  }

  applySocketAuth(socket);
  socket.connect();
};

const socket = (() => {
  const baseUrl = `${server}/${namespace}`;
  let finalUsername = socketUsername;

  if (!finalUsername || finalUsername.length === 0) {
    finalUsername = "CH-Max-Client_" + Math.floor(Math.random() * 1000);
    console.log(
      `No username specified in config.json; using generated username: ${finalUsername}`,
    );
  } else {
    console.log(`Connecting with username: ${finalUsername} to ${baseUrl}`);
  }

  try {
    const s = io.connect(baseUrl, {
      query: { username: finalUsername },
      transports: ["websocket"],
      reconnection: true,
      reconnectionAttempts: Infinity,
      reconnectionDelay: 1000,
      reconnectionDelayMax: 5000,
      autoConnect: false,
    });

    let authRecoveryInFlight = false;

    s.on("connect_error", async (err) => {
      console.log("Socket connect_error:", err.message || err);
      max.outlet("error", "connect_error: " + (err.message || err));

      if (
        !AUTH_ERROR_PATTERN.test(String(err && err.message ? err.message : err))
      ) {
        const reason = refusalReason(err);
        if (reason) {
          console.log(`Could not join ${namespace} on ${server}: ${reason}`);
          max.outlet("spaceError", reason);
          showReconnecting(false);
        }
        return;
      }

      if (authRecoveryInFlight) {
        return;
      }

      authRecoveryInFlight = true;
      try {
        const refreshed = await untilAnswered(refreshSocketSession);
        if (!refreshed) {
          await untilAnswered(establishInitialSession);
        }
        if (!authState.accessToken) {
          emitAuthStatus(
            "auth_missing",
            passwordAuthEnabled
              ? "Password login failed. Check javascript/config.json credentials."
              : "Guest auth unavailable; falling back only works on unauthenticated servers.",
          );
        }
        applySocketAuth(s);
        s.connect();
      } catch (authErr) {
        const message =
          authErr && authErr.message ? authErr.message : String(authErr);
        emitAuthStatus("auth_recovery_failed", message);
        max.outlet("error", "auth_recovery_failed: " + message);
        showReconnecting(false);
      } finally {
        authRecoveryInFlight = false;
      }
    });

    s.on("reconnect_failed", () => {
      console.log("Socket reconnect_failed");
      max.outlet("error", "reconnect_failed");
    });

    return s;
  } catch (err) {
    console.log("Error creating socket:", err.message || err);
    max.outlet("error", "socket_init_error: " + (err.message || err));
    throw err;
  }
})();

// Each control has its own limit: on average one value per interval, and up to
// CONTROL_BURST values at once, so the notes of a chord all go out. Beyond that
// only its latest value waits: for its turn, or for a connection.
const CONTROL_INTERVAL_MS = 30;
const CONTROL_BURST = 12;
const MAX_IDLE_CONTROLS = 1000;
const paced = new Map();
// Values that leave together at the end of this moment, in order.
let outbox = [];
// Controls one message can carry, or 0 when the hub takes them one by one.
let controlsTogether = 0;
let turnTimer = null;

// When this control may send its next value.
const turnOf = (control) =>
  control.paidUntil - CONTROL_INTERVAL_MS * (CONTROL_BURST - 1);

const sendOutbox = () => {
  const values = outbox;
  outbox = [];
  if (!socket.connected) {
    // The connection dropped just now. Only the latest value of each waits.
    for (const { control, outgoing } of values.reverse()) {
      control.latest = control.latest || outgoing;
    }
    return;
  }
  const controls = values.map(({ outgoing }) => outgoing);
  if (controlsTogether > 1 && controls.length > 1) {
    for (let i = 0; i < controls.length; i += controlsTogether) {
      socket.emit("controls", {
        controls: controls.slice(i, i + controlsTogether),
      });
    }
  } else {
    controls.forEach((outgoing) => socket.emit("control", outgoing));
  }
};

const sendLatest = (control) => {
  if (outbox.length === 0) setImmediate(sendOutbox);
  outbox.push({ control, outgoing: control.latest });
  control.latest = null;
  control.paidUntil =
    Math.max(control.paidUntil, Date.now()) + CONTROL_INTERVAL_MS;
};

// Sends the controls whose turn it is. Those whose turn is less than half an
// interval away go along, so that they share a message.
const takeTurns = () => {
  turnTimer = null;
  if (!socket.connected) return;
  const soon = Date.now() + CONTROL_INTERVAL_MS / 2;
  for (const control of paced.values()) {
    if (control.latest && turnOf(control) <= soon) sendLatest(control);
  }
  scheduleTurns();
};

const scheduleTurns = () => {
  if (turnTimer || !socket.connected) return;
  let next = Infinity;
  for (const control of paced.values()) {
    if (control.latest) next = Math.min(next, turnOf(control));
  }
  if (next < Infinity) {
    turnTimer = setTimeout(takeTurns, Math.max(1, next - Date.now()));
  }
};

const forgetIdleControls = () => {
  const now = Date.now();
  for (const [key, control] of paced) {
    if (!control.latest && control.paidUntil < now) paced.delete(key);
  }
};

const sendControl = (outgoing) => {
  const key = JSON.stringify([outgoing.mode, outgoing.target, outgoing.header]);
  let control = paced.get(key);
  if (!control) {
    if (paced.size >= MAX_IDLE_CONTROLS) forgetIdleControls();
    control = { latest: null, paidUntil: 0 };
    paced.set(key, control);
  }
  const waiting = control.latest !== null;
  control.latest = outgoing;
  if (waiting || !socket.connected) return;
  if (turnOf(control) <= Date.now()) sendLatest(control);
  else scheduleTurns();
};

const sendWaitingControls = () => {
  if (!socket.connected) return;
  for (const control of paced.values()) {
    if (control.latest) sendLatest(control);
  }
  sendOutbox();
};

// Sends anything else right away, after the control values that came before it.
const sendNow = (name, outgoing) => {
  sendWaitingControls();
  socket.emit(name, outgoing);
};

// What each list does in Max, and what arrived for a list that is off. The
// hub may keep sending those, as older ones do.
const listHandlers = {};
const hiddenLists = {};

const emptyList = (name) => {
  if (/Users$/.test(name)) return { users: [] };
  if (/Room/.test(name)) return { rooms: {} };
  return /Controls$/.test(name) ? { controls: [] } : { events: [] };
};

const onList = (name, show) => {
  listHandlers[name] = show;
  socket.on(name, (data) => {
    if (chosenLists.has(name)) show(data);
    else hiddenLists[name] = data;
  });
};

const turnList = (name, on) => {
  if (chosenLists.has(name) === on) return false;
  if (on) {
    chosenLists.add(name);
    if (hiddenLists[name]) listHandlers[name](hiddenLists[name]);
  } else {
    chosenLists.delete(name);
    // An old list would look as if it were still up to date.
    listHandlers[name](emptyList(name));
  }
  delete hiddenLists[name];
  return true;
};

// For the Available buttons on the modules. CH-Client keeps each listChoice and
// sends it back when this script starts again; a listState is only shown.
const showListStates = () => {
  LISTS.forEach((name) =>
    max.outlet("listState", name, chosenLists.has(name) ? 1 : 0),
  );
};

// Whether the choice changed while the client was connecting, when the hub may
// already have been told the earlier one.
let listsUnsent = false;

let wasConnected = false;
let reconnecting = false;

// The Connect button says "Reconnecting" while the client looks for its hub
// again after a dropout.
const showReconnecting = (bool) => {
  if (reconnecting === bool) return;
  reconnecting = bool;
  max.outlet("reconnecting", bool ? 1 : 0);
};

const announcedEvents = new Set();

// The first publish of an event only announces it.
const announcesOnly = (outgoing) =>
  outgoing.mode === "publish" && !announcedEvents.has(outgoing.header);

// An event means "now", so one that happens during a dropout is not sent late.
// One that only announces the event can wait.
const sendEvent = (outgoing) => {
  const announces = announcesOnly(outgoing);
  if (wasConnected && !socket.connected && !announces) {
    maxErrorHandler(`Not connected: event ${outgoing.header} was not sent.`);
    return;
  }
  if (outgoing.mode === "publish") announcedEvents.add(outgoing.header);
  sendNow("event", outgoing);
};

// For the CH-OSC modules. What comes from OSC is not passed back to OSC.
const osc = createOsc({
  push: (type, target, header, values) => {
    if (type === "chat") maxHandlers.chat(target, ...values);
    else if (type === "event") sendEvent({ mode: "push", target, header });
    else sendControl({ mode: "push", target, header, values });
  },
  show: (id, what, ...values) =>
    max.outlet("oscState", id, what, ...values),
  log: (text) => maxErrorHandler(text),
});

let senderFlag = false,
  controlDetail = false,
  eventDetail = false,
  roomDetail = false,
  _username = "",
  clients = [];

const maxHandlers = {
  // Messages from Max to CH-Server

  thisClient: (maxInstance) => {
    if (!clients.includes(maxInstance)) {
      clients.push(maxInstance);
      max.outlet("clients", ...clients);
    }
  },

  addUsername: (name) => {
    if (name === undefined || name === null) {
      maxErrorHandler("Username cannot be undefined or null.");
      return;
    }

    let cleaned = String(name);
    const replaceVals = /[^A-Z0-9]+/gi;
    cleaned = cleaned.replace(replaceVals, "_").trim();

    if (!cleaned) {
      maxErrorHandler("Username cannot be empty/blank after cleaning.");
      return;
    }

    const outgoing = { username: cleaned };
    socket.emit("addUsername", outgoing);
  },

  sender: (bool) => {
    if (bool === undefined) {
      maxErrorHandler("Sender flag must include 0 or 1.");
    } else {
      senderFlag = bool;
      max.outlet("senderFlag", "toggles", "set", bool);
    }
  },

  controlDetail: (bool) => {
    controlDetail = bool;
    socket.emit("getMyControls");
  },

  eventDetail: (bool) => {
    eventDetail = bool;
    socket.emit("getMyEvents");
  },

  roomDetail: (bool) => {
    roomDetail = bool;
    socket.emit("getAvailableRooms");
    socket.emit("getMyRooms");
  },

  // Turns lists on or off: lists availableControls 0 myControls 1, or
  // lists all 0. Without a name, only says which ones are on.
  lists: (...args) => {
    const changes = [];
    for (let i = 0; i < args.length; i += 2) {
      const name = args[i];
      const on = Number(args[i + 1]);
      if (name !== "all" && !LISTS.includes(name)) {
        maxErrorHandler(
          `No list is called ${name}. Use all or: ${LISTS.join(", ")}.`,
        );
        return;
      }
      if (on !== 0 && on !== 1) {
        maxErrorHandler(`Use 0 or 1 after ${name}.`);
        return;
      }
      changes.push([name, on === 1]);
    }
    let changed = false;
    for (const [name, on] of changes) {
      for (const list of name === "all" ? LISTS : [name]) {
        if (turnList(list, on)) changed = true;
        max.outlet("listChoice", list, on ? 1 : 0);
      }
    }
    if (changed) {
      // For the next connection, and for this one if the hub can change it.
      const lists = [...chosenLists];
      if (socket.auth) socket.auth.lists = lists;
      if (socket.connected) socket.emit("setLists", { lists });
      else listsUnsent = socket.active;
    }
    max.outlet("lists", ...(chosenLists.size > 0 ? chosenLists : ["none"]));
  },
  // A module that opens asks for this, so that its button is right.
  listStates: showListStates,

  // Settings from a CH-OSC module.
  oscModule: (id, setting, ...values) => osc.set(id, setting, ...values),

  // Event & control broadcast

  publish: (...args) => {
    let outgoing = {
      mode: "publish",
    };
    if (args.length > 2) {
      outgoing.target = args[0];
      outgoing.header = args[1];
      outgoing.values = args.slice(2);
      osc.fromPatch("control", outgoing.header, outgoing.values);
      sendControl(outgoing);
    } else {
      outgoing.target = args[0];
      outgoing.header = args[1];
      if (!announcesOnly(outgoing)) osc.fromPatch("event", outgoing.header);
      sendEvent(outgoing);
    }
  },

  push: (...args) => {
    let outgoing = { mode: "push" };
    if (args.length > 2) {
      outgoing.target = args[0];
      outgoing.header = args[1];
      outgoing.values = args.slice(2);
      osc.fromPatch("control", outgoing.header, outgoing.values);
      sendControl(outgoing);
    } else {
      outgoing.target = args[0];
      outgoing.header = args[1];
      if (!announcesOnly(outgoing)) osc.fromPatch("event", outgoing.header);
      sendEvent(outgoing);
    }
  },

  // Chat broadcast

  chat: (...args) => {
    try {
      if (!args || args.length < 2) {
        maxErrorHandler("Chat requires at least a target and a message.");
        return;
      }

      const target = String(args[0]).trim() || "all";
      const message = args.slice(1).map(String).join(" ");

      console.log(`chat message to ${target}: ${message}`);

      const outgoing = {
        target,
        chat: message,
      };

      sendNow("chat", outgoing);
    } catch (err) {
      maxErrorHandler("Chat error: " + (err.message || err));
    }
  },

  // Control management

  observeControl: (header) => {
    let outgoing = { header: header };
    socket.emit("observeControl", outgoing);
  },

  unobserveControl: (header) => {
    let outgoing = { header: header };
    socket.emit("unobserveControl", outgoing);
  },

  observeAllControl: (bool) => {
    let outgoing = { observe: bool };
    socket.emit("observeAllControl", outgoing);
    socket.emit("getMyControls");
  },

  clearControl: (header) => {
    let outgoing = { header: header };
    sendNow("clearControl", outgoing);
    socket.emit("getMyControls");
  },

  // Event management

  observeEvent: (header) => {
    let outgoing = { header: header };
    socket.emit("observeEvent", outgoing);
  },

  unobserveEvent: (header) => {
    let outgoing = { header: header };
    socket.emit("unobserveEvent", outgoing);
  },

  observeAllEvents: (bool) => {
    let outgoing = { observe: bool };
    socket.emit("observeAllEvents", outgoing);
    socket.emit("getMyEvents");
  },

  clearEvent: (header) => {
    let outgoing = { header: header };
    announcedEvents.delete(header);
    socket.emit("clearEvent", outgoing);
    socket.emit("getMyEvents");
  },

  // Room management

  joinRoom: (roomName) => {
    let outgoing = { room: roomName };
    sendNow("joinRoom", outgoing);
  },

  leaveRoom: (roomName) => {
    let outgoing = { room: roomName };
    sendNow("leaveRoom", outgoing);
  },

  getAvailableRooms: () => {
    socket.emit("getAvailableRooms");
  },

  // Error
  [max.MESSAGE_TYPES.ALL]: (handled) => {
    if (!handled) {
      maxErrorHandler(
        "Invalid message format!" +
          "\n" +
          "~ Controls and events should be preceded by 'publish' or 'push.'" +
          "\n" +
          "~ Manual chat messages should be preceded by 'chat' and followed by user/room name or 'all.'" +
          "\n" +
          "~ Other data retrieval options include: getUsers, observeControl, joinRoom, etc.",
      );
    }
  },
};
// --------------------
// Max Client Error Handler
maxErrorHandler = (err) => {
  console.log(err);
  max.outlet("error", err);
};

// --------------------

max.addHandlers(maxHandlers);

// Handling connect/disconnect
socket.on("connect", () => {
  if (listsUnsent) socket.emit("setLists", { lists: [...chosenLists] });
  listsUnsent = false;
  wasConnected = true;
  reconnecting = false;
  max.outlet("connected", 1);
  // After what socket.io itself kept, such as rooms to join.
  setImmediate(sendWaitingControls);
});

// This function is only useful if the disconnect comes from the server
socket.on("disconnect", (reason) => {
  console.log("Socket disconnected:", reason);
  controlsTogether = 0;
  max.outlet("connected", 0);
  if (socket.active) showReconnecting(true);
});

// The hub answers that it takes up to this many controls in one message.
socket.on("ch:controls-together", (data) => {
  controlsTogether = Math.floor(Number(data && data.max)) || 0;
});

// --------------------
// Incoming from server

// Generic messages from server
socket.on("serverMessage", (incoming) => {
  max.outlet("serverMessage", incoming.message);
});

// Other info from server

socket.on("myUsername", (data) => {
  _username = data.username;
  max.outlet("myUsername", _username);
});

onList("allUsers", (data) => {
  let allUsers = data.users;
  let allUsersView = { Users: allUsers };
  let allUsersUmenu = { items: allUsers };
  max.outlet("allUsersView", allUsersView);
  max.outlet("allUsersUmenu", allUsersUmenu);
});

onList("otherUsers", (data) => {
  let otherUsers = data.users;
  let otherUsersView = { Users: otherUsers };
  let otherUsersUmenu = { items: otherUsers };
  max.outlet("otherUsersView", otherUsersView);
  max.outlet("otherUsersUmenu", otherUsersUmenu);
});

onList("allRoomDetails", (data) => {
  max.outlet("allRoomDetails", data);
  let roomsDetails = data.rooms;
  let rooms = Object.keys(roomsDetails);
  let allRoomsView;
  if (roomDetail) {
    allRoomsView = { Rooms: roomsDetails };
  } else allRoomsView = { Rooms: rooms };
  let allRoomsUmenu = { items: rooms };
  max.outlet("allRoomsView", allRoomsView);
  max.outlet("allRoomsUmenu", allRoomsUmenu);
});

onList("availableControls", (data) => {
  let details = data.controls;
  let headers = details.map((h) => h.header);
  let availableControlsView;
  if (controlDetail) {
    availableControlsView = { AvailableControls: details };
  } else availableControlsView = { AvailableControls: headers };
  let availableControlsUmenu = { items: headers };
  max.outlet("availableControlsView", availableControlsView);
  max.outlet("availableControlsUmenu", availableControlsUmenu);
});

onList("observedControls", (data) => {
  let details = data.controls;
  let headers = details.map((h) => h.header);
  let observedControlsView;
  if (controlDetail) {
    observedControlsView = { ObservedControls: details };
  } else observedControlsView = { ObservedControls: headers };
  let observedControlsUmenu = { items: headers };
  max.outlet("observedControlsView", observedControlsView);
  max.outlet("observedControlsUmenu", observedControlsUmenu);
});

onList("myControls", (data) => {
  let details = data.controls;
  let headers = details.map((h) => h.header);
  let myControlsView;
  if (controlDetail) {
    myControlsView = { MyControls: details };
  } else myControlsView = { MyControls: headers };
  let myControlsUmenu = { items: headers };
  max.outlet("myControlsView", myControlsView);
  max.outlet("myControlsUmenu", myControlsUmenu);
});

onList("availableEvents", (data) => {
  let details = data.events;
  let headers = details.map((h) => h.header);
  let availableEventsView;
  if (eventDetail) {
    availableEventsView = { AvailableEvents: details };
  } else availableEventsView = { AvailableEvents: headers };
  let availableEventsUmenu = { items: headers };
  max.outlet("availableEventsView", availableEventsView);
  max.outlet("availableEventsUmenu", availableEventsUmenu);
});

onList("observedEvents", (data) => {
  let details = data.events;
  let headers = details.map((h) => h.header);
  let observedEventsView;
  if (eventDetail) {
    observedEventsView = { ObservedEvents: details };
  } else observedEventsView = { ObservedEvents: headers };
  let observedEventsUmenu = { items: headers };
  max.outlet("observedEventsView", observedEventsView);
  max.outlet("observedEventsUmenu", observedEventsUmenu);
});

onList("myEvents", (data) => {
  let details = data.events;
  let headers = details.map((h) => h.header);
  let myEventsView;
  if (eventDetail) {
    myEventsView = { MyEvents: details };
  } else myEventsView = { MyEvents: headers };
  let myEventsUmenu = { items: headers };
  max.outlet("myEventsView", myEventsView);
  max.outlet("myEventsUmenu", myEventsUmenu);
});

onList("availableRooms", (data) => {
  let roomList = Object.keys(data.rooms);
  let availableRoomsView;
  if (roomDetail) {
    availableRoomsView = { AvailableRooms: data.rooms };
  } else availableRoomsView = { AvailableRooms: roomList };
  let availableRoomsUmenu = { items: roomList };
  max.outlet("availableRoomsView", availableRoomsView);
  max.outlet("availableRoomsUmenu", availableRoomsUmenu);
});

onList("myRooms", (data) => {
  let roomList = Object.keys(data.rooms);
  let myRoomsView;
  if (roomDetail) {
    myRoomsView = { MyRooms: data.rooms };
  } else myRoomsView = { MyRooms: roomList };
  let myRoomsUmenu = { items: roomList };
  max.outlet("myRoomsView", myRoomsView);
  max.outlet("myRoomsUmenu", myRoomsUmenu);
});

// Data from server

socket.on("control", (incoming) => {
  let sender = incoming.from;
  let header = incoming.header;
  let values = incoming.values;
  osc.fromHub("control", header, values, sender === _username);
  if (Array.isArray(values)) {
    if (senderFlag) {
      max.outlet(sender, header, ...values);
    } else max.outlet(header, ...values);
  } else {
    if (senderFlag) {
      max.outlet(sender, header, values);
    } else max.outlet(header, values);
  }
});

socket.on("event", (incoming) => {
  let sender = incoming.from;
  let header = incoming.header;
  osc.fromHub("event", header, null, sender === _username);
  if (senderFlag) {
    max.outlet(sender, header);
  } else max.outlet(header);
});

socket.on("chat", (incoming) => {
  let sender = incoming.id;
  let message = incoming.chat;
  max.outlet("chat", `${sender}: ${message}`);
});

max.outlet("currentSpace", namespace);
showListStates();
// CH-Client answers with the choices made since it was opened.
max.outlet("scriptReady");
bootstrapSocketConnection(socket);
