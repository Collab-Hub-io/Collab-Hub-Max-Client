// --------------------------------------------------------------------------
// OSC for the CH-OSC modules. CH-ClientScript.js uses this, so there is no
// second program. Every open CH-OSC module has its own settings here.
//
//   To OSC:   /control/<header> <values>, /event/<header>
//   From OSC: the same, /<room or person>/control/<header>, /chat <text>, and
//             any other address: /1/fader1 0.5 is the control 1/fader1
// --------------------------------------------------------------------------

const dgram = require("dgram"),
  dns = require("dns"),
  os = require("os");

const TYPES = ["control", "event", "chat"];
// One part of an address: the characters that OSC allows in names.
const SAFE_PART = /^[^\s#*,/?[\]{}\x00-\x1f\x7f-\uffff]{1,64}$/;
const MAX_HEADER_LENGTH = 128;
const MAX_VALUES = 64;
// Bundles for later than this come from a computer whose clock is wrong.
const MAX_WAIT_MS = 60000;
// What comes back from the other program within this time is an echo.
const ECHO_MS = 250;
// Shows the last message at most this often.
const SHOW_MS = 250;
const SECONDS_1900_TO_1970 = 2208988800;

// ---- The OSC format

const paddedString = (text) => {
  const bytes = Buffer.from(text, "utf8");
  // At least one zero, up to a multiple of four.
  return Buffer.concat([bytes, Buffer.alloc(4 - (bytes.length % 4))]);
};

const encode = (address, values) => {
  let types = ",";
  const parts = [];
  for (const value of values) {
    if (typeof value === "number") {
      // Always decimal, so that a slider doesn't change its type at 0 and 1.
      const bytes = Buffer.alloc(4);
      bytes.writeFloatBE(Math.fround(value), 0);
      types += "f";
      parts.push(bytes);
    } else if (typeof value === "boolean") {
      types += value ? "T" : "F";
    } else {
      types += "s";
      parts.push(
        paddedString(typeof value === "string" ? value : JSON.stringify(value)),
      );
    }
  }
  return Buffer.concat([paddedString(address), paddedString(types), ...parts]);
};

// The shortest number that is the same 32-bit float: 0.1, not 0.10000000149.
const shortFloat = (value) => {
  if (!Number.isFinite(value) || Number.isInteger(value)) return value;
  for (let digits = 6; digits < 9; digits++) {
    const short = Number(value.toPrecision(digits));
    if (Math.fround(short) === value) return short;
  }
  return value;
};

const decodeMessage = (packet) => {
  let at = 0;
  const take = (length) => {
    if (length < 0 || at + length > packet.length) throw new Error("too short");
    at += length;
    return at - length;
  };
  const string = () => {
    const end = packet.indexOf(0, at);
    if (end < 0) throw new Error("text without an end");
    const text = packet.toString("utf8", at, end);
    at = Math.min(packet.length, end + 4 - ((end - at) % 4));
    return text;
  };
  const address = string();
  const values = [];
  const types = at < packet.length ? string() : ",";
  if (types[0] !== ",") throw new Error("no types");
  for (const type of types.slice(1)) {
    if (type === "f") values.push(shortFloat(packet.readFloatBE(take(4))));
    else if (type === "i") values.push(packet.readInt32BE(take(4)));
    else if (type === "d") values.push(packet.readDoubleBE(take(8)));
    else if (type === "h") {
      const start = take(8);
      values.push(
        packet.readInt32BE(start) * 4294967296 + packet.readUInt32BE(start + 4),
      );
    } else if (type === "s" || type === "S") values.push(string());
    else if (type === "c") {
      values.push(String.fromCharCode(packet.readUInt32BE(take(4))));
    } else if (type === "T" || type === "I") values.push(1);
    else if (type === "F") values.push(0);
    else if (type === "t") take(8);
    else if (type === "r" || type === "m") take(4);
    else if (type === "b") {
      const size = packet.readUInt32BE(take(4));
      take(size + ((4 - (size % 4)) % 4));
    } else if (!"N[]".includes(type)) throw new Error(`unknown type ${type}`);
  }
  return { address, values: values.slice(0, MAX_VALUES) };
};

// The messages in a packet, each with the time it is for, or 0 for now.
const decode = (packet, time = 0, depth = 0) => {
  if (packet[0] === 0x2f) return [{ ...decodeMessage(packet), time }];
  if (packet.toString("latin1", 0, 8) !== "#bundle\0" || packet.length < 16) {
    throw new Error("not OSC");
  }
  if (depth > 8) throw new Error("too many bundles in bundles");
  const seconds = packet.readUInt32BE(8);
  const part = packet.readUInt32BE(12) / 4294967296;
  const due =
    seconds === 0 ? 0 : (seconds - SECONDS_1900_TO_1970 + part) * 1000;
  const messages = [];
  for (let at = 16; at < packet.length;) {
    const size = packet.readUInt32BE(at);
    at += 4;
    if (size === 0 || at + size > packet.length) throw new Error("too short");
    messages.push(...decode(packet.slice(at, at + size), due, depth + 1));
    at += size;
  }
  return messages;
};

// ---- Addresses

const parseAddress = (address) => {
  const parts = address.split("/").slice(1);
  if (parts.length === 0 || parts.some((part) => !SAFE_PART.test(part))) {
    return null;
  }
  const at = TYPES.includes(parts[0]) ? 0 : 1;
  const type = parts[at];
  const header = parts.slice(at + 1).join("/");
  const known = TYPES.includes(type) && (header !== "" || type === "chat");
  const result = known
    ? { type, header, target: at === 0 ? "" : parts[0] }
    : { type: "", header: parts.join("/"), target: "" };
  return result.header.length > MAX_HEADER_LENGTH ? null : result;
};

// With plain addresses a control goes out without "/control", except where that
// would be read as something else.
const addressOf = (type, header, plain) => {
  const parts = header.split("/");
  const inside = header[0] === "/" ? parts.slice(1) : parts;
  if (inside.some((part) => !SAFE_PART.test(part))) return "";
  const other = TYPES.includes(parts[0]) || TYPES.includes(parts[1]);
  return type === "control" && plain && !other && header[0] !== "/"
    ? `/${header}`
    : `/${type}/${header}`;
};

const noSlash = (name) => name.replace(/^\//, "");

// Reads the filter: names with spaces or commas between them. A * stands for
// anything, so synth/* is every name that starts with synth/.
const readNames = (values) => {
  const typed = values
    .map(String)
    .join(" ")
    .split(/[\s,]+/)
    .filter(Boolean);
  // The whole address works too: /control/slider1 is slider1.
  const names = typed.concat(
    typed.map((name) => name.replace(/^\/?(control|event)\//, "")),
  );
  const patterns = names.map(
    (name) =>
      new RegExp(
        `^${noSlash(name)
          .split("*")
          .map((part) => part.replace(/[\\^$.+?()[\]{}|]/g, "\\$&"))
          .join(".*")}$`,
      ),
  );
  return (header) => patterns.some((one) => one.test(noSlash(header)));
};

// Whether a message to this address also arrives on this computer.
const isThisComputer = (host) => {
  if (/^(127\.|0\.0\.0\.0$|255\.255\.255\.255$)/.test(host)) return true;
  const bytes = host.split(".").map(Number);
  return [].concat(...Object.values(os.networkInterfaces())).some((one) => {
    if (one.address === host) return true;
    if (!/^\d+\.\d+\.\d+\.\d+$/.test(one.netmask)) return false;
    const mask = one.netmask.split(".").map(Number);
    return one.address
      .split(".")
      .every((byte, i) => (Number(byte) | (~mask[i] & 255)) === bytes[i]);
  });
};

// ---- The modules

const isSwitch = (value) => value === 0 || value === 1;
const isPort = (value) =>
  Number.isInteger(value) && value > 0 && value <= 65535;
const isName = (value) => String(value).trim() !== "";

const SETTINGS = {
  outlet: { start: 1, valid: isSwitch }, // from the hub to the right outlet
  incoming: { start: 0, valid: isSwitch }, // from the hub to OSC
  mine: { start: 0, valid: isSwitch }, // what this patch sends, to OSC
  filter: { start: 0, valid: isSwitch }, // incoming: only these names
  names: { start: [], valid: () => true },
  plain: { start: 0, valid: isSwitch }, // /filter for /control/filter
  host: { start: "127.0.0.1", valid: isName },
  outPort: { start: 57121, valid: isPort },
  listen: { start: 0, valid: isSwitch }, // from OSC to the hub
  inPort: { start: 57120, valid: isPort },
  target: { start: "all", valid: isName },
};

// push(type, target, header, values) sends to the hub. show(id, what, ...values)
// shows something on a module, or sends it out of its right outlet.
module.exports = ({ push, show, log }) => {
  const modules = new Map();
  const skipped = new Set();
  let recent = [];
  let sender = null;

  const every = (action) => modules.forEach((one) => action(one));

  const state = (one, what, text) => {
    if (one.shown[what] === text) return;
    one.shown[what] = text;
    show(one.id, what, text);
  };

  // The last message, at most every SHOW_MS, and always the latest.
  const showLast = (one, what, address, values) => {
    one.last[what] = [address, ...values].join(" ").slice(0, 60);
    if (one.timers[what]) return;
    const next = () => {
      const text = one.last[what];
      one.last[what] = null;
      one.timers[what] = null;
      if (text === null || !modules.has(one.id)) return;
      state(one, what, text);
      one.timers[what] = setTimeout(next, SHOW_MS);
    };
    next();
  };

  // -- To OSC

  const keyOf = (type, header, values) =>
    JSON.stringify([
      type,
      noSlash(header),
      values.map((v) =>
        typeof v === "number"
          ? Math.fround(v)
          : typeof v === "boolean"
            ? +v
            : v,
      ),
    ]);

  const forgetOld = () => {
    const now = Date.now();
    while (recent.length > 0 && now - recent[0].time > ECHO_MS) recent.shift();
  };

  // Another program that sends back what it gets would make a circle.
  const isEcho = (key) => {
    forgetOld();
    const at = recent.findIndex((one) => one.key === key);
    if (at >= 0) recent.splice(at, 1);
    return at >= 0;
  };

  const getSender = () => {
    if (sender) return sender;
    sender = dgram.createSocket("udp4");
    sender.on("error", (err) => log(`CH-OSC could not send: ${err.message}`));
    sender.bind(0, () => sender && sender.setBroadcast(true));
    return sender;
  };

  const toAddress = (one, type, header) => {
    const address = addressOf(type, header, one.plain === 1);
    if (!address && skipped.size < 1000 && !skipped.has(header)) {
      skipped.add(header);
      log(`CH-OSC skips ${header}: OSC doesn't allow that name.`);
    }
    return address;
  };

  // The right outlet: the same message inside Max, without a port.
  const toOutlet = (one, type, header, values) => {
    const address = toAddress(one, type, header);
    if (!address) return;
    const items = values.map((value) =>
      typeof value === "number" || typeof value === "string"
        ? value
        : typeof value === "boolean"
          ? +value
          : JSON.stringify(value),
    );
    show(one.id, "osc", address, ...items);
    showLast(one, "lastOut", address, values);
  };

  const send = (one, type, header, values) => {
    if (!one.address) return;
    const address = toAddress(one, type, header);
    if (!address) return;
    recent.push({ key: keyOf(type, header, values), time: Date.now() });
    forgetOld();
    const packet = encode(address, values);
    getSender().send(
      packet,
      0,
      packet.length,
      one.outPort,
      one.address,
      (e) => {
        if (e)
          state(one, "outStatus", `Could not send: ${e.code || e.message}`);
      },
    );
    showLast(one, "lastOut", address, values);
  };

  const toValues = (values) =>
    values === undefined || values === null ? [] : [].concat(values);

  // -- From OSC

  const receive = (one, { address, values }) => {
    const parsed = parseAddress(address);
    if (!parsed) {
      state(one, "inStatus", `Can't use the address ${address.slice(0, 40)}`);
      return;
    }
    const { header } = parsed;
    // As in Max: with a value it is a control, without one an event.
    const type = parsed.type || (values.length > 0 ? "control" : "event");
    if (
      type === "chat"
        ? values.length === 0
        : type === "control" && values.length === 0
    ) {
      state(one, "inStatus", `${address.slice(0, 40)} came without a value`);
      return;
    }
    if (!parsed.target && isEcho(keyOf(type, header, values))) return;
    state(one, "inStatus", `Listening on port ${one.inPort}`);
    showLast(one, "lastIn", address, values);
    push(type, parsed.target || String(one.target).trim(), header, values);
  };

  const onPacket = (one, packet) => {
    let messages;
    try {
      messages = decode(packet);
    } catch (err) {
      state(one, "inStatus", "Something arrived that isn't OSC");
      return;
    }
    // The messages of a bundle go together, at their time.
    const byTime = new Map();
    for (const message of messages) {
      const wait = message.time - Date.now();
      const key = wait > 0 && wait <= MAX_WAIT_MS ? message.time : 0;
      if (!byTime.has(key)) byTime.set(key, []);
      byTime.get(key).push(message);
    }
    for (const [time, together] of byTime) {
      const run = () => together.forEach((message) => receive(one, message));
      if (time === 0) {
        run();
        continue;
      }
      const timer = setTimeout(() => {
        one.waiting.delete(timer);
        run();
      }, time - Date.now());
      one.waiting.add(timer);
    }
  };

  const stopListening = (one) => {
    one.waiting.forEach(clearTimeout);
    one.waiting.clear();
    if (one.socket) one.socket.close();
    one.socket = null;
    one.boundPort = 0;
  };

  const startListening = (one) => {
    const socket = dgram.createSocket("udp4");
    const port = one.inPort;
    one.socket = socket;
    one.boundPort = port;
    socket.on("message", (packet) => {
      if (one.socket === socket) onPacket(one, packet);
    });
    socket.on("error", (err) => {
      if (one.socket !== socket) return;
      stopListening(one);
      state(
        one,
        "inStatus",
        err.code === "EADDRINUSE"
          ? `Another program uses port ${port}`
          : `Can't use port ${port}: ${err.code || err.message}`,
      );
      every(checkOut);
    });
    socket.bind(port, () => {
      if (one.socket === socket) {
        state(one, "inStatus", `Listening on port ${port}`);
      }
    });
  };

  // -- Settings

  const checkOut = (one) => {
    const wanted = one.incoming === 1 || one.mine === 1;
    let own = false;
    if (one.resolved && isThisComputer(one.resolved)) {
      every((other) => {
        if (other.boundPort === one.outPort) own = true;
      });
    }
    one.address = wanted && !own ? one.resolved : "";
    const receives = one.incoming === 1 || one.outlet === 1;
    const filtered = receives && one.filter === 1 ? ", filtered" : "";
    state(
      one,
      "outStatus",
      wanted && own
        ? `CH-OSC itself listens on port ${one.outPort}. Choose another.`
        : filtered && one.names.length === 0
          ? "The filter has no names yet, so nothing passes"
          : !wanted
            ? one.outlet === 1
              ? `OSC from right outlet, no port${filtered}`
              : "Off"
            : one.resolved
              ? `Sending to ${one.host} port ${one.outPort}${filtered}`
              : one.lookedUp
                ? `Can't find ${one.host}`
                : `Looking for ${one.host}`,
    );
  };

  const apply = (one) => {
    one.applying = null;
    if (one.socket && (one.listen !== 1 || one.boundPort !== one.inPort)) {
      stopListening(one);
    }
    if (one.listen !== 1) state(one, "inStatus", "Off");
    else if (!one.socket) startListening(one);

    const host = String(one.host).trim();
    if (one.lookingFor !== host) {
      one.lookingFor = host;
      one.resolved = "";
      one.lookedUp = false;
      dns.lookup(host, { family: 4 }, (err, address) => {
        if (one.lookingFor !== host || !modules.has(one.id)) return;
        one.resolved = err ? "" : address;
        one.lookedUp = true;
        checkOut(one);
      });
    }
    // A module that starts to listen can change this for the others.
    every(checkOut);
  };

  const open = (id) => {
    const one = {
      id,
      socket: null,
      boundPort: 0,
      waiting: new Set(),
      timers: {},
      last: {},
      shown: {},
      lookingFor: "",
      resolved: "",
      address: "",
      matches: () => false,
    };
    for (const name of Object.keys(SETTINGS)) one[name] = SETTINGS[name].start;
    modules.set(id, one);
    return one;
  };

  const close = (one) => {
    modules.delete(one.id);
    clearTimeout(one.applying);
    Object.values(one.timers).forEach(clearTimeout);
    stopListening(one);
    if (modules.size === 0 && sender) {
      sender.close();
      sender = null;
    }
    every(checkOut);
  };

  return {
    // A setting and its value, or hello when a module opens, or close.
    set: (id, setting, ...values) => {
      // Max can put the word symbol in front of a text.
      if (setting === "symbol") [setting, ...values] = values;
      if (values[0] === "symbol" && values.length > 1) values.shift();
      let one = modules.get(id);
      if (setting === "close") {
        if (one) close(one);
        return;
      }
      if (!one) one = open(id);
      if (setting === "hello") {
        one.shown = {}; // a module that opens again shows everything
      } else {
        const known = Object.prototype.hasOwnProperty.call(SETTINGS, setting);
        if (!known) {
          log(
            `CH-OSC has no setting ${setting}. ` +
              `Use ${Object.keys(SETTINGS).join(", ")}.`,
          );
          return;
        }
        const value = setting === "names" ? values : values[0];
        if (value === undefined || !SETTINGS[setting].valid(value)) {
          log(`CH-OSC can't use ${setting} ${values.join(" ")}.`);
          return;
        }
        one[setting] = value;
        if (setting === "names") one.matches = readNames(values);
      }
      // Number boxes send every value on the way to the last one.
      clearTimeout(one.applying);
      one.applying = setTimeout(() => apply(one), 100);
    },

    // A control or event from the hub..
    fromHub: (type, header, values, isOwn) => {
      if (isOwn || modules.size === 0) return;
      const name = String(header);
      every((one) => {
        if (one.incoming !== 1 && one.outlet !== 1) return;
        if (one.filter === 1 && !one.matches(name)) return;
        const list = toValues(values);
        if (one.outlet === 1) toOutlet(one, type, name, list);
        if (one.incoming === 1) send(one, type, name, list);
      });
    },

    // A control or event that this patch sends to the hub.
    fromPatch: (type, header, values) => {
      every((one) => {
        if (one.mine === 1) send(one, type, String(header), toValues(values));
      });
    },
  };
};

Object.assign(module.exports, { encode, decode });
