# Controls

Every way of telling the island to do something lives in the `controls`
section of the config, edited on **Settings → Controls**. Any trigger can
carry any supported action.

## Triggers

| Key | Trigger | Default |
| --- | --- | --- |
| `controls.click` | Click | `expand` |
| `controls.doubleClick` | Double click | `none` |
| `controls.middleClick` | Middle click | `quickActionsOrPlayPause` |
| `controls.rightClick` | Right click | `settings` |
| `controls.longPress` | Press and hold | `quickActions` |
| `controls.scrollUp` | Scroll up | `volumeUp` |
| `controls.scrollDown` | Scroll down | `volumeDown` |
| `controls.hover` | Rest the pointer on the island | `peek` |

Trigger tuning:

| Key | Meaning | Default |
| --- | --- | --- |
| `controls.longPressMs` | How long a press has to be held | `450` |
| `controls.hoverDelay` | How long the pointer has to rest, in ms | `180` |
| `controls.collapseOnLeave` | Fold the dashboard when the pointer leaves | `true` |
| `controls.volumeStep` | Percent per scroll step | `5` |

While the island shows a panel with its own controls - a share offer, a focus
session or Quick Actions - those controls take priority over pointer triggers.
Actions other than volume steps fire at most once per scroll gesture.

## Actions

| Id | What it does |
| --- | --- |
| `none` | Nothing |
| `expand` | Open or fold the dashboard |
| `collapse` | Fold the island back to its idle size |
| `peek` | Show what is playing while the pointer rests (hover only) |
| `dismiss` | Dismiss the activity the island is showing |
| `settings` | Open the settings window |
| `quickActions` | Open or close the searchable Quick Actions palette |
| `quickActionsOrPlayPause` | Open Quick Actions if no player is active; otherwise play or pause |
| `playPause`, `next`, `previous` | Control the active player |
| `volumeUp`, `volumeDown` | Change the output volume by `controls.volumeStep` |
| `focus` | Start a focus session, or stop the running one |
| `dnd` | Toggle do not disturb |

The action list is defined in `qml/Actions.qml`; the island and settings window
both use it. User-defined routines are managed separately under
**Settings → Quick Actions**; see [Quick Actions](quick-actions.md).

## Keyboard shortcuts

`controls.shortcuts` maps an action id to a key combination in Qt's portable
text form, for example:

```json
"controls": {
  "shortcuts": {
    "quickActions": "Meta+Space",
    "focus": "Meta+Shift+F"
  }
}
```

The island registers them with KDE's global shortcut service (KGlobalAccel),
so they work in every app and also show up under **System Settings → Shortcuts
→ Atoll**. An empty string, or a missing entry, leaves the action unbound.
Without KGlobalAccel at build time the section is hidden and
`atollctl action <id>` can invoke an action manually.

## From scripts

```sh
atollctl action quickActions
```

This calls the D-Bus method `org.atoll.Atoll.action(id)`.

## Older configs

Configs written before the Controls page keep working. On load, legacy trigger
values are migrated when the corresponding new value is not set:

| Old key | New key |
| --- | --- |
| `behavior.clickAction` | `controls.click` |
| `behavior.middleClickAction` | `controls.middleClick` |
| `behavior.rightClickAction` | `controls.rightClick` |
| `behavior.scrollAdjustsVolume: false` | `controls.scrollUp` / `scrollDown` = `none` |
| `behavior.volumeStep` | `controls.volumeStep` |
| `behavior.hoverPeek` / `behavior.expandOnHover` | `controls.hover` (`peek`, `expand` or `none`) |
| `behavior.hoverDelay` | `controls.hoverDelay` |
| `behavior.collapseOnLeave` | `controls.collapseOnLeave` |
| `ai.longPressMs` | `controls.longPressMs` |

Legacy assistant and office action IDs are mapped to `quickActions`; the old
`officeOrPlayPause` ID maps to `quickActionsOrPlayPause`.
