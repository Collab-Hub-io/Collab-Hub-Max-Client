# Collab-Hub Max Client 0.3.9

<br/>

<img src="../media/img/CH-Title.png" alt="Collab-Hub Logo" height="50"/> &nbsp; &nbsp; <img src="../media/img/Max-Logo.png" alt="Max Logo" height="50"/>

<br/>

---

## Overview

The Collab-Hub Max Client is a tool designed to facilitate communication with the Collab-Hub server from within Cycling 74's [Max](https://cycling74.com/products/max). This client will help you send/receive data over the internet between Max and/or other platforms.

The Max Client package consists of a set of modules (built as abstractions that run inside bpatchers) that can be used in different combinations depending on your needs.

The Collab-Hub Max Client is based on [NodeForMax](https://docs.cycling74.com/nodeformax/api/).

<br/>

---

## Getting Started

0. This current version is intended as a Max Package. If you've downloaded this package from Max Package Manager, you can skip all remaining steps.
1. If you DID NOT download this package from the Max Package Manager, please take the following steps to manually add this as a Max Package. This will ensure all the available refpages, docs, and templates are available to you.
2. Download the Collab-Hub-Max-Client folder from GitHub using the green Code button near the top of this page. Either choose "Download ZIP" or, if you're comfortable using git, you can clone the repo.
3. Move this entire folder into your **~/Documents/Max 9/Packages** folder (**~/Documents/Max 8/Packages** for Max 8). IF you are using Git to clone this repo, you can create an 'alias' and place that alias folder in the Max Packages folder.
4. Start using Collab-Hub by opening _Collab-Hub Modules.maxpat_ from **Extras > Collab-Hub Modules** from the top menu bar.

   `If you have a previous version of this repository within Max's file structure / file preferences, Max might accidentally open the incorrect / older version of a module. Please remove references to older Collab-Hub Client, as these will be the most up-to-date and stable.`

DEMO VIDEO COMING SOON

### Passwordless And Authenticated Server Test

The Max client now defaults to passwordless guest login when `password` is blank. Set startup options in [javascript/config.json](../javascript/config.json):

```json
{
  "namespace": "hub",
  "username": "optional_guest_name",
  "password": "",
  "server": "http://localhost:3001"
}
```

With a blank `password`, the Max client will:

1. Request a guest session through `/api/v1/auth/guest`
2. Attach the returned access token to the Socket.IO connection
3. Refresh the session automatically if the socket token expires
4. Use a server-generated guest name if `username` is blank

If you set both `username` and `password`, the Max client will instead:

1. Log in through `/api/v1/auth/login`
2. Attach the returned access token to the Socket.IO connection
3. Refresh the session automatically if the socket token expires

If the client connects to an older server that does not support `/api/v1/auth/guest`, it falls back to the older unauthenticated socket behavior.

<img src="../media/img/for-readme/Demo-Cap.png" alt="Demo Patch" height="400">

<br/>

---

## Modules

Each of the modules is designed to implement a specific function or group of related functions of Collab-Hub. They can be mixed and matched as needed. Each module has an inlet and outlet that can be used to send and receive messages to/from the server. Alternatively, outgoing messages can be connected to a _send toCH-Server_ object, while incoming messages can be intercepted with a _receive fromCH-Server_ object.

<br/>

### CH-Client

The **CH-Client** module is the bare minimum needed to connect to Collab-Hub. It is possible to build a setup using only this module if you do not require the functions of the other modules.

- **Change Username:** Click to change username from the automatically generated username (e.g. User000) to something else.
- **Space:** Shows the space (namespace) this client joins. Click it to type another one, such as `hub`, `osu` or `s/fancy-koala-1324`, or paste the space's web address. If the client is connected, it reconnects in the new space. The choice is saved in `config.json`.
- **Connect:** Toggle the Connect button to connect/disconnect from the Collab-Hub server. It says **Reconnecting** while the client looks for the server again after a lost connection. Press it then to stop trying.
- **Server:** Shows the server this client connects to. Click it to choose another one or to type an address. The choice is saved in `config.json`. Disconnect and connect again to use it.
- **Connect Status:** The LED next to the **Connect** button will light up to confirm a successful connection.
- **Flags:** Toggling the **Flags** button on/off determines whether or not incoming controls and events are prepended with a username flag (e.g. for routing purposes).
- **Simple Chat:** As the name implies, this is a text box for sending chat messages to all other users.
- **Users Display:** This window displays the usernames of all connected users in your space.

<img src="../media/img/for-readme/Client-Cap.png" alt="CH-Client module" height="169"/>

<br/>

### CH-Chat

The **CH-Chat** module provides extended chat functionality. Incoming chat messages appear in the module, with the latest at the top.

- **all:** Chat messages are sent to all users.
- **user:** Chat messages are sent to one specific user (dropdown menu with usernames is provided below the text box).
- **room:** Chat messages are sent to users in a room (dropdown menu with room names is provided below the text box).

<img src="../media/img/for-readme/Chat-Cap.png" alt="CH-Chat module" height="169"/>

<br/>

### CH-Rooms

The **CH-Rooms** module provides the ability to create, join, and leave rooms on the server. Rooms are a way to create groups of users that can receive controls, events, or chat messages directed only to them.

- **Available:** A button that turns the AvailableRooms list on or off, along with the Join menu.
- **AvailableRooms:** A display that lists all rooms available to join (rooms you are not already in).
- **Create Room:** Click to create a new room (you will be prompted to provide a room name).
- **Details:** A toggle that switches between a minimal view (room names only) and detailed view (room names with all room members listed) in the AvailableRooms and MyRooms displays.
- **Join:** Select a room name from the dropdown menu to join an existing room that you are not already in.
- **Leave:** Select a room name from the dropdown menu to leave a room that you are currently in.
- **MyRooms:** A display that lists all of the rooms that you are currently in.

<img src="../media/img/for-readme/Rooms-Cap.png" alt="CH-Rooms module" height="169"/>

<br/>

### CH-Controls

The **CH-Controls** module provides a way to see and manage your control headers and choose controls to observe. This module is only really useful when sending/receiving controls using the **publish** mode.

- **Available:** A button that turns the AvailableControls list on or off, along with the headers in the Observe menu. Controls you already observe keep arriving.
- **AvailableControls:** A display that lists all of the available published controls (ones that you are not already observing).
- **Clear:** Choose one of your published control headers from the dropdown menu to clear it from the server.
- **Details:** A toggle that switches between a minimal view (control headers only) and detailed view (control headers with all available info listed, including sender, observers, and format of values) in the AvailableControls, ObservedControls, and MyControls displays.
- **MyControls:** A display that lists all of the control headers that you have published to the server.
- **Observe:** Choose an available control header from the dropdown menu to start observing (you will start receiving this control data).
- **ObservedControls:** A display that lists the controls you are currently observing.
- **Stop:** Choose an available control header from the dropdown menu to stop observing (you will no longer receive this control data).

<img src="../media/img/for-readme/Controls-Cap.png" alt="CH-Controls module" height="169"/>

<br/>

### CH-Events

The **CH-Events** module provides a way to see and manage your event headers and choose events to observe. This module is only really useful when sending/receiving events using the **publish** mode.

- **Available:** A button that turns the AvailableEvents list on or off, along with the headers in the Observe menu. Events you already observe keep arriving.
- **AvailableEvents:** A display that lists all of the available published events (ones that you are not already observing).
- **Clear:** Choose one of your published event headers from the dropdown menu to clear it from the server.
- **Details:** A toggle that switches between a minimal view (event headers only) and detailed view (event headers with all available info listed, including sender and observers) in the AvailableEvents, ObservedEvents, and MyEvents displays.
- **MyEvents:** A display that lists all of the event headers that you have published to the server.
- **Observe:** Choose an available event header from the dropdown menu to start observing (you will start receiving this event).
- **ObservedEvents:** A display that lists the events you are currently observing.
- **Stop:** Choose an available event header from the dropdown menu to stop observing (you will no longer receive this event).

<img src="../media/img/for-readme/Events-Cap.png" alt="CH-Events module" height="169"/>

<br/>

### CH-OSC

The **CH-OSC** module connects Collab-Hub to programs that speak OSC, such as TouchOSC, TouchDesigner or SuperCollider. There is nothing to run in Terminal. It works while CH-Client is connected, with your own username, space and rooms. Its buttons are off until you turn them on. Other people don't notice it, because messages on the hub stay normal controls and events.

- **Right outlet:** Gives you the controls and events you receive as OSC messages, such as `/control/slider1 0.5`, to use inside Max with a _route_ object. It needs no port and no button, and follows **Filter** and **Plain addresses**. Your own messages don't come out here.
- **Incoming as OSC:** Sends the controls and events you receive to your OSC program.
- **Filter:** When it is on, only the names next to it pass. Click the names to type them, with spaces between them. `synth/*` is every name that starts with `synth/`. When it is off, everything you receive passes. The filter doesn't apply to your own messages.
- **My messages as OSC:** Sends a copy of your own controls and events to your OSC program, such as `push all slider1 0.5`. They still go to the hub.
- **Send to** and **port** (left): The computer and port your OSC program listens on. `127.0.0.1` is this computer.
- **Plain addresses:** When it is on, the control `1/fader1` goes out as `/1/fader1` instead of `/control/1/fader1`, which suits touch controllers. Events always start with `/event/`.
- **OSC out to CH** and **port** (right): Listens for OSC on that port and pushes it to the hub. Any program on your network can send to it.
- **Send to** (right): Who gets those messages: `all`, a room or a username.

| OSC | Collab-Hub |
| --- | --- |
| `/control/synth/filter 440` | The control `synth/filter` |
| `/event/go` | The event `go` |
| `/1/fader1 0.5` | From OSC: the control `1/fader1`. An address without a value is an event. |
| `/strings/control/bow 1` | From OSC: the control `bow`, for the room or person `strings` |
| `/chat hello` | From OSC: a chat message |

A bundle with a time tag waits until its time, up to a minute. The trip through the hub comes on top. Numbers always go out as decimal ones. What your OSC program sends straight back is ignored, so messages don't go round in circles.

The settings last until you close the module. To keep them with your patch, send them to its inlet when the patch opens, for example from a _loadbang_:

    osc host 192.168.1.20, osc outPort 9000, osc names go synth/*, osc filter 1, osc incoming 1

The settings are `incoming`, `mine`, `filter`, `names`, `plain`, `host`, `outPort`, `listen`, `inPort`, `target` and `outlet`. `osc outlet 0` turns the right outlet off. You can open more than one CH-OSC module, for example one for each program.

<br/>

### CH-Timer and CH-Web

These two modules show web pages inside Max. They do not use CH-Client.

- **CH-Timer:** A timer that people in the same timer room share, for keeping time together in a performance.
- **CH-Web:** The Collab-Hub Web Interface, which acts as another user. It is handy for testing.

<br/>

---

## Message Formats

### Outgoing data

All outgoing control and event communications between users on Collab-Hub operate in the following modes:

- **Publish** - Published controls/events are automatically registered to the server but will only be sent to users that choose to "observe" them. Their availability is advertised in the AvailableControls and AvailableEvents displays in the CH-Controls and CH-Events modules, respectively.
- **Push** - Pushed controls/events are sent directly to the intended targets. They are not advertised in AvailableControls or AvailableEvents.

You may decide to use these two modes in the following example scenarios:

- If you have a Max patch that generates a lot of control data (e.g. using several LFOs) and you want to have an impromptu jam with some friends over the internet, you would **publish** those controls so that other users can selectively receive and map that data _à la minute_.
- If you are composing a piece with Max for laptop ensemble that has a known set of parameters and/or performers, you probably want to **push** controls and events since they will likely be routed and mapped the same way for each performance.

The max client expects to receive outgoing control data in the following format:

    mode target header value(s)

...and outgoing event data in the following format:

    mode target header

For example, a valid published control message would look like this:

    publish all slider 5

...while a valid pushed event would look like this:

    push all bang

For **pushed and published** controls/events, the target should be a username, room name, or the word 'all' (sent to everyone in your space).

**Controls** can move as fast as you like. Each control sends about one value every 30 ms, and always its latest one. Up to 12 values can go out at once, so a chord such as this one arrives complete:

    push all note 60 100, push all note 64 100, push all note 67 100

In a long, dense stream of notes, give each voice or pitch its own header.

**Events** are never held back. An event sent while the connection is lost is not sent later, and the Max Console says so. The first publish of an event is the exception, because it only announces the event.

<br/>

### Incoming data

Incoming controls/events will be in this format (for controls):

    header value(s)

...or this format (for events):

    header

Optionally, if the _Flags_ button is enabled in the **CH-Client** module in the receiver's patch, the sender's username will be prepended to all incoming controls and events:

    sender header value(s)

...or:

    sender header

This makes it easy in Max to route incoming data (e.g. using the _route_ or _select_ objects) by header and/or the sender's username.

<br/>

---

## Other Commands

Much of the functionality below is built into dropdown menus, buttons, and toggles of the modules. However, you can also implement them manually in your patch if you prefer by sending the following commands to any module inlet or a _send toCH-Server_ object. They work once CH-Client is connected.

Connect or disconnect (only into the inlet of CH-Client):

    connect '0/1'

Change username:

    addUsername 'username'

Toggle sender flags (prepends the sender's username to all incoming controls/events):

    sender '0/1'

Toggle detailed view on/off for controls displays:

    controlDetail '0/1'

Toggle detailed view on/off for events displays:

    eventDetail '0/1'

Toggle detailed view on/off for room displays:

    roomDetail '0/1'

Turn lists off or on, such as the published controls you could observe. Lists that are off leave more room for your controls and events in large sessions, and their displays and menus are empty:

    lists availableControls 0
    lists availableControls 1 myControls 1
    lists all 0

The names are `allUsers`, `otherUsers`, `allRoomDetails`, `availableRooms`, `myRooms`, `availableControls`, `observedControls`, `myControls`, `availableEvents`, `observedEvents` and `myEvents`. `lists` by itself outputs the ones that are on. All are on by default. A choice lasts until you close CH-Client. The **Available** buttons on CH-Rooms, CH-Controls and CH-Events change the same settings, also before you connect; the latest change wins. To keep a choice for good, set `lists` in `config.json`. Controls, events and chat arrive whatever you choose.

Send chat messages (use 'all' for target to send to everyone):

    chat 'target' 'message'

Start observing a published control:

    observeControl 'header'

Stop observing a published control:

    unobserveControl 'header'

Start/stop observing all published controls:

    observeAllControl '0/1'

Clear a published control header from the server:

    clearControl 'header'

Start observing a published event:

    observeEvent 'header'

Stop observing a published event:

    unobserveEvent 'header'

Start/stop observing all published events:

    observeAllEvents '0/1'

Clear a published event header from the server:

    clearEvent 'header'

Join a room (will create the room if it does not already exist):

    joinRoom 'roomname'

Leave a room:

    leaveRoom 'roomname'

<br/>

---

## Going Further

### The Client Script

The file called 'CH-ClientScript.js' is the client script that loads in the _node.script_ object inside the CH-Client module. This script is all that is really needed to communicate with the Collab-Hub server from within Max. Experienced users may wish to build their patches around just a _node.script_ object running 'CH-ClientScript.js', mitigating the need for the provided modules.

<img src="../media/img/for-readme/Script-Cap.png" alt="Node Script" height="120
"/>

<br/>

### Initialization with config.json

Users can initialize some settings at the time of connection by changing entries in the 'config.json' file.

    {
        "namespace": "hub",
        "username": "",
        "password": "",
        "server": "https://server.collab-hub.io"
    }

- **namespace:** The default Collab-Hub collective namespace is "hub". You can also change this with the **Space** button on the CH-Client module. Contact us if you think you or your group may have a need for your own namespace.
- **username:** By default, a random username is assigned in the format 'User000' if this entry is empty. You can have your username set to something else at the time of connection by entering it here (assuming that the username is not already in use by someone else). Usernames can always be changed after connection from within Max.
- **password:** Only needed with an account. Leave it empty to join as a guest.
- **server:** The Collab-Hub server to connect to. You can also change this with the **Server** button on the CH-Client module, for example when you run your own server.
- **lists:** Optional. The lists you want, such as `"allUsers myRooms"`, or `"none"`. Without it you get all of them. See the `lists` message under Other Commands for the names.

---

## Changelog

- Unreleased
  - CH-Client has a Space button for typing the space (namespace) to join. It is saved in `config.json`.
  - CH-Client says on the Space button when the server refuses a space.
  - CH-Client opens with the server saved in `config.json` instead of always going back to https://server.collab-hub.io.
  - Controls are limited one by one (each about every 30 ms), so moving several at once no longer loses any. Events, chat and room messages are not limited.
  - Chords arrive complete: a control can send up to 12 values at once before its limit applies. In a long, dense stream of notes, give each voice or pitch its own header, because beyond the limit only the latest value is sent.
  - Controls that move at the same time travel in one message, when the hub supports it.
  - After a lost connection, only the latest value of each control is sent, not every value in between.
  - An event sent while the connection is lost is no longer delivered late. The Max Console says which event was not sent.
  - CH-Client asks the hub only for the lists it uses. You can turn off more of them with the `lists` message or in `config.json`.
  - CH-Rooms, CH-Controls and CH-Events have an **Available** button that turns their list of available rooms, controls or events on or off.
  - New module: CH-OSC, which connects OSC programs to Collab-Hub without a separate bridge, and gives you incoming messages as OSC inside Max. It has a help page and a tutorial (Tutorial 06).
  - The Connect button says "Reconnecting" while CH-Client looks for its server again after a lost connection.
  - A client that starts before its server logs in as soon as the server answers.
  - The server window accepts addresses with a port, IP addresses and any domain.
  - The server window opens at the size of its contents.
  - The `thisClient` message no longer stops the client script.
  - The client logs in as a guest, or with the `username` and `password` in `config.json`. Servers without logins still work.
  - The READMEs, tutorials, help and reference pages describe Spaces, the **Available** buttons, chords and lost connections, with new pictures of the modules.
  - Updated the connection library, socket.io-client, from 4.0.0 to 4.8.4.

- #0.3.9
  - Tidied how CH-Client sets itself up when it opens.

- #0.3.7
  - CH-Client outputs every room with its members (`allRoomDetails`, `allRoomsView` and `allRoomsUmenu`).
  - New module: ch.web, which shows the web client inside Max.
  - New simple send-and-receive patch.
  - Help for ch.timer and ch.web, and pictures in the reference pages.

- #0.3.6
  - CH-Client now has interface to change server url.
  - Moved Default Server to http://server.collab-hub.io, was previously https://ch-server.herokuapp.com
  - Ability to add change server locations, anticipating 0.4.0 release of localized servers for RaspberryPis.
  - Moved Web Interface to http://server.collab-hub.io, should look different
  - Max Help should load for core Objects: Client, Chat, Rooms, Controls, Events
  - New module: ch.timer!
  - Add Max Snippet and Paste-From grouping for fast startup

- #0.3.5
  - Mostly cosmetic adjustments. Color mode from Max 8 to Max 9 made some text hard to reaad.

- #0.3.4
  - Corrected Web Interface Link in Main Tutorial Page.
  - Clippings 'CH-ToServer' object had a misspelling.
  - Namespace still defaults to '/hub'. Changing namespace should now be done on the `/javascript/config.json` file, rather than the embedded `CH-ClientScript.js`. Within the config, no leading slash needed.
  - Upon connection, Collab-Hub and Server Related messages should appear in Max Console.

- #0.3.3
  - Added more Max Package files
    - Add Max Topic Vignettes
    - Max Tutorials (Getting Started)
    - Max Clippings
  - Updated CH-Client Module
    - Only one connection to server is allowed; a warning dialog popup will let user decide what to do
    - Client's username shows on the module
  - Updated the Chat-Module
    - Still can send messages to all, users, and rooms
    - Chat all arrive in Chat module Window

- #0.3.2
  - Implemented Max Package structure including
    - Max Help XMLs
    - Max Ref Pages
    - Max Topic Vignettes
    - Max Template
  - Updated CH-Client Module
    - Can now receive command / attribute changes into inlet. Previously had to use mouse.
      - Connect 0/1
      - addUsername <username>
      - senderFlags 0/1
    - Module will not receive command / attribute changes unless connected
      - Can still change username prior to connecting
  - Publish Mode requires 'target' value when manually sending messageType
    - Previously, 'all' was default and unchangeable
    - Push Mode messages must have a target of 'all', username, or roomname to publish and Events and Controls
