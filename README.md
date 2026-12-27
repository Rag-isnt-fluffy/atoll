<p align="center">
  <img src="data/icons/atoll.svg" alt="Atoll" width="128">
</p>

<h1 align="center">Atoll</h1>

<p align="center">
  <b>The dynamic island, for KDE Plasma.</b><br>
  Music, notifications, focus and quick actions - in one shape that grows out of the top of your screen.
</p>

<p align="center">
  <a href="#install">Install</a> &nbsp;·&nbsp;
  <a href="#everything-at-a-glance">Features</a> &nbsp;·&nbsp;
  <a href="#controls">Controls</a> &nbsp;·&nbsp;
  <a href="#in-depth">In depth</a> &nbsp;·&nbsp;
  <a href="LICENSE">GPL-3.0</a>
</p>

<br>

<p align="center"><img src="docs/screenshots/hero.png" alt="The Atoll dashboard unfolded on a KDE Plasma desktop, showing the clock, the playing track, notifications and quick toggles"></p>

<br>

Atoll sits at the top edge of your screen and changes shape to show whatever
just happened: the volume you changed, the message that arrived, the song that
started. Click it and it unfolds into a dashboard. Hold it for Quick Actions.
When nothing is going on, it shrinks back to the clock.

It is a native Qt 6 / QML application on `wlr-layer-shell` - no Quickshell, no
AGS, no Hyprland - built to feel at home on Plasma. Every picture on this page
was taken on a real Plasma 6 desktop, not in a mock-up.

<br>

## Everything at a glance

<table>
  <tr>
    <td width="50%" valign="top">
      <img src="docs/screenshots/idle.png" alt="The island at rest with the clock and the cover of the playing track">
      <h3>At rest</h3>
      The clock, the cover of whatever is playing and a dot for anything waiting. A small satellite buds off while music plays.
    </td>
    <td width="50%" valign="top">
      <img src="docs/screenshots/osd.png" alt="The island showing the volume at 95 percent">
      <h3>Volume and brightness</h3>
      Anything Plasma announces - volume, brightness, microphone, keyboard layout - appears right where you are looking.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="docs/screenshots/focus.png" alt="A focus session counting down on the island">
      <h3>Focus</h3>
      A focus timer with breaks, gentle audio and a quiet mode for notifications, counting down on the island.
    </td>
    <td width="50%" valign="top">
      <img src="docs/screenshots/focus.png" alt="The focus timer in Atoll">
      <h3>Focus Desk</h3>
      A manual task list beside your focus timer and calendar, with the current task, next event and break countdown.
    </td>
  </tr>
</table>

<br>

## The dashboard

Click the island and it unfolds. The clock and the date sit at the top, then
whatever is playing with a seekable bar and its transport, then the
notifications you have not dealt with, then a row of toggles.

Which transport buttons are there is yours to choose under **Settings → Media**:
shuffle, previous, play/pause, next and repeat, in that order, with the classic
three shown when you have never said otherwise (`media.transportButtons`).

It also carries the audio output you are listening on, the Bluetooth devices
and Wi-Fi networks you use, and a **Focus** tile that starts a session with one
click.

<br>

## Focus Desk, Quick Actions and System Watch

**Focus Desk** puts a small manual task list alongside the existing focus
timer and calendar. See the selected task, the next calendar event and the
timer (including breaks); add tasks, mark them done, or start a focus session.
Tasks are stored locally with your focus state.

**Quick Actions** is a searchable command palette for explicit Atoll actions
and user-defined routines. A routine can open installed desktop applications
and change a short allowlist of Atoll settings. Before it runs, review the
actions and settings and confirm; routines do not accept shell commands or
infer actions from natural-language requests. Configure them under
**Settings → Quick Actions**. See [Quick Actions](docs/quick-actions.md) for
the routine format and limits.

**System Watch** adds optional local CPU, memory, storage and battery status
cards to the dashboard, with configurable threshold alerts. Monitoring is
local and can be switched off under **Settings → Content**.

<br>

## Controls

<p align="center"><img src="docs/screenshots/settings-controls.png" alt="The Controls page of the settings window, assigning an action to every click and scroll" width="760"></p>

Every way of telling the island to do something lives on one page. Click,
double click, middle click, right click, press and hold, scroll up, scroll down
and resting the pointer can each carry an action: open the dashboard or Quick
Actions, play or skip, change the volume, start a focus session,
toggle do-not-disturb, or open the settings.

Each action can also get a **system-wide keyboard shortcut**, recorded right on
the page. Shortcuts are registered with KDE's global shortcut service, so they
work in every app and appear under *System Settings → Shortcuts → Atoll* as
well. The full list of triggers and actions is in [docs/controls.md](docs/controls.md).

<br>

## Settings that stay out of the way

The settings window edits the same file the island watches, so every change
lands on the island as you make it. There is no apply button.

<table>
  <tr>
    <td width="50%"><img src="docs/screenshots/settings-placement.png" alt="Placement settings: island shape, monitors and position"></td>
    <td width="50%"><img src="docs/screenshots/settings-appearance.png" alt="Appearance settings: accent, background and edges"></td>
  </tr>
  <tr>
    <td align="center"><b>Placement</b><br>Notch or pill, which monitors, which corner.</td>
    <td align="center"><b>Appearance</b><br>Accent from the album art, colours, edges and motion.</td>
  </tr>
  <tr>
    <td width="50%"><img src="docs/screenshots/settings-media.png" alt="Media settings: audio outputs and the hover player"></td>
    <td width="50%"><img src="docs/screenshots/settings-controls.png" alt="Controls settings: triggers and shortcuts"></td>
  </tr>
  <tr>
    <td align="center"><b>Media</b><br>Audio outputs, the hover player, lyrics.</td>
    <td align="center"><b>Controls and Quick Actions</b><br>Click triggers, shortcuts and reviewable routines.</td>
  </tr>
</table>

Open it with a right click on the island, the gear in the dashboard,
`atollctl settings` or `atoll --settings`. <kbd>Ctrl</kbd>+<kbd>F</kbd> searches
every page.

<br>

## Install

### Arch, in one go

```sh
git clone https://github.com/jojo2k7/atoll.git
cd atoll
./scripts/install.sh
```

That installs what is missing, builds, installs into `/usr` and starts the
island as a user service, so it comes back with every login. It asks before it
installs the optional extras, and the only step it runs as root is the install
itself.

From the AUR, once it is published there: `yay -S atoll` for a release, or
`yay -S atoll-git` to follow the development branch. Both PKGBUILDs live in
[`packaging/`](packaging).

### By hand

Dependencies: `qt6-base qt6-multimedia qt6-declarative qt6-svg layer-shell-qt kcoreaddons ki18n dbus wayland`,
plus `cmake ninja qt6-shadertools extra-cmake-modules wayland` to build
(`wayland-scanner` generates the lock-screen protocol; without it everything
else still builds).
Optional: `kglobalaccel` for system-wide shortcuts, `cava` for a real spectrum,
`wireplumber` for volume control, `openssl` for encrypted sharing (see
[Sharing files](#sharing-files)).

```sh
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=/usr
cmake --build build
sudo cmake --install build
```

Start it with `atoll`, or enable the bundled user service:

```sh
systemctl --user enable --now atoll.service
```

The lock screen integration (see [On the lock screen](#on-the-lock-screen))
requires an installed copy rather than running from a build directory.

<br>

---

<br>

# In depth

## What it does

| State | What you see |
|---|---|
| **Idle** | The clock, the cover of whatever is playing and a dot for anything waiting - the island always has something to show. A satellite blob buds off it while music plays. |
| **OSD** | Volume, brightness, microphone, keyboard layout, power profile — anything Plasma announces. |
| **Notification** | App icon or image, summary and body, with a progress bar for the notifications that carry one. |
| **Media** | Album art, scrolling title, album, spectrum, and transport controls that fade in on hover. While synced lyrics exist, the second line becomes the words being sung. |
| **Expanded** | Clock, battery, seekable transport, a scrolling lyrics panel, notification history and quick toggles, on one tab - and today's calendar on the other. |
| **Calendar** | Point Atoll at an ICS feed and the dashboard's second tab fills with today's events. The pill mentions the next one when it is less than an hour away. |
| **Sharing** | Drag files onto the island and it turns into a drop target, then a list of the devices nearby. Files coming the other way ask before they land. |
| **Focus Desk** | A local task list beside the focus timer and calendar. |
| **Quick Actions** | Search explicit actions and review user-defined app/settings routines before running them. |
| **System Watch** | Optional local resource cards and threshold alerts. |

### How it gets its information

Atoll never takes anything over. It does not replace your notification daemon
and it does not replace Plasma's OSD:

- **OSD events** are read by watching the method calls Plasma already sends to
  `org.kde.osdService`. That means hardware keys, third-party mixers and
  Plasma's own applets all reach the island without polling PipeWire.
- **Notifications** are read the same way, by asking the bus daemon to make
  Atoll a monitor. Your real daemon — Plasma's, dunst, whatever you run —
  keeps doing its job; Atoll mirrors it. Pairing each observed `Notify` call
  with its reply also recovers the id the daemon handed out, which is what
  makes closing a notification from the island possible.
- **Media** is plain MPRIS2, so Spotify, a browser tab and a local player all
  reach the island the same way: title, artist, album, cover art and position.
  Remote cover art (Spotify hands out an https URL) is fetched once and cached.
- **Lyrics** come from an `.lrc` file next to a local track when there is one,
  and otherwise from [lrclib.net](https://lrclib.net). See [Network](#network)
  for everything Atoll ever sends anywhere.
- **Calendar events** come from ICS feeds you subscribe to - the `webcal://` or
  `https://` address Google Calendar, iCloud, Nextcloud and Outlook all hand
  out. Atoll reads them on a timer, expands repeating events itself, and never
  writes anything back.
- **Nearby devices** are found over the LocalSend protocol: a multicast group
  everyone announces themselves into, and a small HTTP server for the files
  themselves. See [Sharing files](#sharing-files).
- **The accent colour** follows the dominant colour of the current album art.

### Where it appears

By default: one island, on the main monitor, centred at the top, drawn over
whatever Plasma has there. All three parts of that are settings.

- **Screens** - the main monitor (which it keeps following when you dock,
  undock or change which output is primary), every monitor at once, or a
  hand-picked set. Plugging a monitor in or out adds and removes islands by
  itself.
- **Shape** - a notch flush with the edge, or a floating pill.
- **Position** - any of the six edge positions, with margins.
- **Stacking** - which compositor layer to sit on, and whether to cover panels
  or make room for them.
- **Visibility** - always there, stepping aside while an application window
  has the focus ("dodge windows", which loads a small KWin helper script only
  while it is chosen), or hidden whenever it is at rest. A hidden island comes
  back as soon as the pointer reaches the edge.

## Calendar

The dashboard has a second tab, and what fills it is any ICS feed you point
Atoll at. Google Calendar, iCloud, Nextcloud and Outlook all publish one;
`webcal://` and `https://` are both accepted, and the feed is fetched on a
timer and parsed on this machine - repeating events, exceptions and all-day
events included. The tab is there whether or not you have added a feed; turn
`modules.calendar` off and it goes away.

Add feeds under **Settings → Calendar**, or write them into the config:

```json
"calendar": {
  "sources": [
    { "name": "Work", "url": "https://example.com/work.ics" }
  ]
}
```

| Key | Default | Meaning |
|---|---|---|
| `modules.calendar` | `true` | The calendar tab and everything below it. |
| `calendar.sources` | `[]` | The feeds, each `{"name": ..., "url": ...}`. With none the tab is empty. |
| `calendar.lookaheadHours` | `24` | How far ahead an event counts as upcoming. |
| `calendar.fetchIntervalMinutes` | `15` | How often the feeds are re-read. |
| `calendar.showInIdle` | `true` | Whether the pill mentions the next event when it is under an hour away. |

Nothing is written back to the calendar: the feeds are read-only to Atoll, and
an ICS URL is all it ever asks for.

## Focus Desk, Quick Actions and System Watch

The Focus Desk task list is deliberately manual: tasks are never generated
automatically. Select a task to make it current, mark it done, or start a focus
session for it. The desk also shows the next event from your
read-only calendar feed and the current focus or break countdown.

Quick Actions routines are defined in **Settings → Quick Actions**. Each
routine lists desktop application IDs, Atoll action IDs, and an optional JSON
object of approved settings. Atoll shows a preview and waits for confirmation
before running the list. Shell commands and arbitrary setting keys are not
supported. The searchable palette is opened with the `quickActions` action or
the configured trigger.

System Watch samples local CPU and memory usage, home-filesystem storage and
battery status. Enable only the cards you want under **Settings → Content**;
threshold alerts are shown once while a value remains above or below its
configured limit and reset after it returns to a safe range. No samples are
sent over the network.

## Focus sessions

Atoll includes a configurable focus timer with looping local audio, gentle
notch animations, recovery after restart, lock-aware pausing, and a field for
parking stray thoughts. Start one from the dashboard, with the `focus` action,
or with `atollctl focus start`. Configure it under **Settings → Focus**. See
[Focus sessions](docs/focus.md) for the details.

## Audio output selection

Choose the system audio output directly in the island or hover player, including
connecting paired Bluetooth headphones and releasing them for another device.
Output names are configurable per computer. See [audio outputs](docs/audio-outputs.md)
for dependencies, command-line controls, and the limits of AirPods device switching.

## Wi-Fi

The dashboard's toggle row carries the radio, and **Settings → Content** adds a
collapsible panel of nearby networks (`wifi.showInExpanded`). One row per SSID:
a dual-band router and a mesh show up once, the network in use first, the rest
by signal strength, and the list stops at `wifi.maxRows` (12) in dense areas.

Click a network to join it or a connected one to leave it. Joining goes through
NetworkManager on the system bus, so a saved profile reconnects without a
prompt, and a network Atoll has never seen puts up **Plasma's own** password
dialog - the key is stored by NetworkManager, exactly as for any other Wi-Fi
menu, and never passes through Atoll. Enterprise (802.1X) and WEP networks are
listed as such and hand off to Plasma's settings page rather than being
attempted with the wrong key management.

One row per network by default: a router that broadcasts the same network on
2.4, 5 and 6 GHz appears once, labelled with the bands its radios actually
report. Turn **Merge bands of one network** off in **Settings → Content** to
list every band as its own row (`wifi.mergeBands`); the change applies to the
open panel immediately.

Nothing is scanned while the panel is closed. The periodic poll only re-reads
the properties NetworkManager already holds, and a scan goes out when the panel
appears; turning `modules.wifi` off stops the service entirely.

## On the lock screen

Atoll can stay visible while the screen is locked. KWin only hands the
`kde_lockscreen_overlay_v1` protocol to programs that ask for it by name, so
this needs two things:

- Atoll must be **installed**, not run from a build directory. KWin matches the
  running executable against the `Exec=` line of `io.github.atoll.Atoll.desktop`,
  which is why that line carries an absolute path and
  `X-KDE-Wayland-Interfaces=kde_lockscreen_overlay_v1`.
- `lockScreen.enabled` must be on. The permission is asked for before the
  window is mapped, so changing it takes a restart of the island.

What the island shows there is deliberately narrower than what it shows on an
unlocked desktop, because anybody walking past can read it:

| Key | Default | Meaning |
|---|---|---|
| `lockScreen.showMedia` | `true` | Cover, title and artist stay visible. |
| `lockScreen.showNotifications` | `false` | Notification summaries and bodies stay hidden. |
| `lockScreen.allowExpanding` | `false` | The dashboard - and with it the notification history - cannot be opened. |

Locking the screen also collapses an open dashboard.

## Scripting

Atoll exposes `org.atoll.Atoll` on the session bus, which makes the island a
general purpose heads-up display for your own scripts:

```sh
atollctl text drive-harddisk "Backup finished"
atollctl progress cloud-upload 64 "Uploading"
atollctl share ~/Pictures/holiday.jpg
atollctl toggle
atollctl dismiss
atollctl settings
```

`atollctl dismiss` closes whatever has the island's attention - for example,
a notification waiting to be read - and leaves it at rest.
`atoll --dismiss` is the same call by another name, as are `atoll --toggle`,
`--expand`, `--collapse` and `--quit`: each one hands the verb to the running
island over the bus and exits.

```sh
atollctl action quickActions # run any action from docs/controls.md
```

## Sharing files

Drag files - or a whole folder - onto the island. It grows into a drop target
while the drag is over it, and once the files are dropped it lists the devices
it can see; click one and they go. Files arriving the other way announce
themselves the same way, with an Accept and a Decline, and land in your
downloads folder.

**It speaks [LocalSend](https://localsend.org), not AirDrop.** AirDrop has been
reverse-engineered - by the Open Wireless Link project, and more recently by
Google for the Pixel's Quick Share - but on Linux it remains impractical: it
rides on AWDL, Apple's own link layer, and the open implementations need a
wifi card that can be driven in monitor mode with frames injected into it,
which takes the card off the network it was on. LocalSend is documented, has
an app on every platform including iOS and Android, and needs nothing but the
network you are already on. So: install LocalSend on the phone, and the notch
is the desktop half of it.

How it works, briefly:

- Devices find each other on the multicast group `224.0.0.167:53317`, and
  answer each other over HTTP. Nothing leaves the local network, and there is
  no account and no server anywhere.
- Transfers are TLS between two self-signed strangers: the SHA-256 of the
  certificate *is* a device's identity in this protocol, so nothing is
  verified against a certificate authority. Atoll makes its certificate on
  first run with `openssl` and keeps it in `~/.local/share/atoll`. Without
  `openssl` installed sharing falls back to cleartext HTTP, which the
  LocalSend app will not connect to.
- The port is 53317, or the next free one - so Atoll and the LocalSend app can
  run side by side on the same machine.

| Key | Default | Meaning |
|---|---|---|
| `modules.sharing` | `true` | The drop target and the discovery of nearby devices. |
| `sharing.alias` | hostname | How this machine introduces itself. |
| `sharing.receive` | `true` | Whether incoming files are accepted at all. |
| `sharing.autoAccept` | `false` | Take offered files without asking. |
| `sharing.saveDirectory` | your downloads | Where received files land. |
| `sharing.port` | `53317` | HTTP and multicast port. |

`atollctl share <file>...` offers files from a script or a file manager's
"send to" menu, exactly as if they had been dropped on the island.

## Configuring

`~/.config/atoll/atoll.json` is written on first run with every default
spelled out, and it is re-read live — save the file and the island changes
while you watch. Keys you are most likely to want:

| Key | Meaning |
|---|---|
| `island.screens` | `["primary"]`, `["all"]`, or output names such as `["HDMI-A-1", "DP-2"]`. |
| `island.shape` | `"notch"` sits flush against the edge, `"pill"` floats below it. |
| `island.position` | `"top-center"`, `"top-left"`, `"top-right"`, or the three `bottom-*` variants. |
| `island.overlapPanels` | `true` draws over Plasma's panels; `false` respects `island.exclusiveZone`. |
| `island.layer` | `"overlay"`, `"top"`, `"bottom"` or `"background"`. |
| `island.idleMode` | `"auto"`, `"clock"`, `"notch"` or `"hidden"`. |
| `island.alwaysVisible` | Keeps the island on screen even in `"hidden"` mode. |
| `appearance.accent` | `"auto"` follows the album art, or pin a colour. |
| `effects.gooey` | The metaball merge between the island and its satellite. |
| `notifications.ignoredApps` | Apps the island should stay quiet about. |
| `media.preferred` | Player names to favour, in order. |
| `lyrics.enabled` | Whether to look lyrics up at all. |
| `lyrics.offsetMs` | Shifts every lyric line, for players that report position late. |
| `sharing.autoAccept` | Take offered files without asking first. |
| `media.transportButtons` | Which of `shuffle`, `previous`, `playPause`, `next`, `repeat` the dashboard shows. |
| `calendar.sources` | ICS feeds to read, each `{"name": ..., "url": ...}`. |
| `quickActions.routines` | User-defined lists of installed desktop apps, Atoll actions and allowlisted settings. |
| `systemWatch.showCpu` / `showMemory` / `showStorage` / `showBattery` | Which local status cards appear. |
| `systemWatch.cpuThreshold` / `memoryThreshold` / `storageThreshold` | Percent thresholds for high-use alerts. |
| `systemWatch.batteryThreshold` | Low battery percentage for an alert. |
| `lockScreen.enabled` | Whether to ask to stay visible while the session is locked. |

Configs written before islands could span outputs still work: an
`island.screen` string is used when `island.screens` is missing.

## Network

Atoll has no server of its own and no account. Everything it can reach out to
is listed here, and each one is off unless the thing that needs it is on.

- **Lyrics**, while `lyrics.enabled` is on and a track has no local `.lrc`
  file: a lookup at `lrclib.net` carrying the artist, title, album and duration
  of what is playing. Results are cached under `~/.cache/atoll/lyrics`. Turn it
  off in the settings window under *Media and lyrics*, or with
  `"lyrics": { "enabled": false }`.
- **Cover art**, from whatever URL the player advertises - Spotify hands out an
  https link rather than a file. That is the player's server, not ours, and
  fetched art is cached.
- **Calendar feeds**, but only the ones you added yourself, and only while
  `modules.calendar` is on: a GET of each ICS URL every
  `calendar.fetchIntervalMinutes`. Nothing is ever sent back to them.
- **Weather**, only while `idle.showWeather` is on (it is off by default):
  every 15 minutes a forecast request to `api.open-meteo.com` carrying a
  latitude and longitude. Set `weather.latitude` and `weather.longitude` and
  that is all; without them your rough position is looked up once per start
  from your IP address at `ipwho.is`.

Sharing is local traffic only: a multicast announcement on `224.0.0.167:53317`
and HTTP(S) straight between the two devices. Turn the whole thing off with
`"modules": { "sharing": false }` and Atoll stops listening and announcing.

## Troubleshooting

| Variable | Effect |
|---|---|
| `ATOLL_DEBUG_STATE=1` | Logs every state change and incoming event. |
| `ATOLL_DEBUG_SURFACE=1` | Paints the whole layer surface so its bounds are visible. |
| `ATOLL_DEBUG_GRAB=<path>` | Saves one rendered frame and exits (`ATOLL_DEBUG_GRAB_DELAY` in ms). |
| `ATOLL_NO_LAYER_SHELL=1` | Falls back to an ordinary window, for X11 or a nested compositor. |

If the island says it cannot watch the session bus, the bus daemon refused
`BecomeMonitor`; media control still works but OSD and notification mirroring
do not.

## Known limitations

- Notification **actions** are best effort. As a bus observer Atoll can
  re-broadcast `ActionInvoked`, but senders that filter on the daemon's bus
  name will ignore it.
- One island process per session. It serves every output you asked for; a
  second instance refuses to start.
- Staying on the lock screen only works on KWin, and only for an installed
  Atoll. Other compositors do not offer the protocol, and the island then
  disappears with the session like any other window.
- Sharing is LocalSend, not AirDrop: an Apple device needs the LocalSend app
  to appear in the list. Sending to the LocalSend app also needs `openssl`
  present when Atoll first runs, because that app refuses cleartext peers.
- Lyrics are only as good as the database. Anything lrclib has never seen shows
  as "No lyrics for this track"; an `.lrc` file next to a local track always
  wins.

## License

GPL-3.0-or-later. See [LICENSE](LICENSE).
