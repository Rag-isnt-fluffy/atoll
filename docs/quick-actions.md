# Quick Actions

Open the searchable palette with the `quickActions` action (press and hold by
default), a keyboard shortcut, or `atollctl action quickActions`. Choose a
built-in Atoll action to run it, or select a saved routine to review its steps.
Routines run only after you confirm the preview.

## Routines

Create and remove routines under **Settings → Quick Actions**. The equivalent
config shape is:

```json
{
  "quickActions": {
    "routines": [
      {
        "name": "Start writing",
        "apps": ["org.kde.kate.desktop"],
        "actions": ["focus"],
        "settings": {"notifications.dnd": true}
      }
    ]
  }
}
```

- `name` is required, unique without regard to case, and at most 40 characters.
- `apps` contains installed desktop-file IDs ending in `.desktop` (up to 6).
  Atoll resolves these IDs from application directories; it does not run shell
  commands or accept arbitrary executable paths.
- `actions` contains supported Atoll action IDs (up to 8). The routine action
  allowlist is defined in `qml/Actions.qml`; it excludes actions that would
  reopen the palette or require a pointer-specific context.
- `settings` is optional and can only contain:
  `notifications.dnd`, `focus.intention`, `media.showOnPlay`,
  `modules.systemWatch`, and `island.hideMode`. The visibility setting accepts
  `none`, `dodge`, or `autohide`; the other settings accept the appropriate
  boolean value, except `focus.intention`, which accepts up to 120 characters.

Each routine is shown as a reviewable list of apps, actions and settings
changes before it runs. Applications are launched first, followed by settings
changes and Atoll actions. If an application ID cannot be resolved, the
remaining routine settings and actions are not run; any earlier app that
already launched cannot be rolled back.
