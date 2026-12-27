// SPDX-FileCopyrightText: 2026 The Atoll contributors
// SPDX-License-Identifier: GPL-3.0-or-later
pragma Singleton

import QtQuick

/**
 * Everything the island can be told to do, and everything that can tell it.
 *
 * Both processes read this list: the island to run an action, the settings
 * window to offer it. Any trigger can carry any action - a scroll that opens
 * Any trigger can carry any action. See docs/controls.md.
 */
QtObject {
    /**
     * The actions. `group` sorts them in the picker; `shortcut` is false for
     * the few that only make sense with a pointer on the island.
     */
    readonly property var all: [
        { id: "none", label: qsTr("Nothing"), group: "", icon: "none", shortcut: false },

        { id: "expand", label: qsTr("Open dashboard"), group: qsTr("Island"), icon: "expand", shortcut: true },
        { id: "collapse", label: qsTr("Collapse"), group: qsTr("Island"), icon: "collapse", shortcut: true },
        { id: "peek", label: qsTr("Peek at what is playing"), group: qsTr("Island"), icon: "peek", shortcut: false },
        { id: "dismiss", label: qsTr("Dismiss current activity"), group: qsTr("Island"), icon: "dismiss", shortcut: true },
        { id: "settings", label: qsTr("Open settings"), group: qsTr("Island"), icon: "settings", shortcut: true },

        { id: "quickActions", label: qsTr("Quick Actions"), group: qsTr("Island"), icon: "actions", shortcut: true },
        { id: "quickActionsOrPlayPause", label: qsTr("Quick Actions, else play / pause"), group: qsTr("Island"), icon: "actions", shortcut: true },

        { id: "playPause", label: qsTr("Play / pause"), group: qsTr("Media"), icon: "playPause", shortcut: true },
        { id: "next", label: qsTr("Next track"), group: qsTr("Media"), icon: "next", shortcut: true },
        { id: "previous", label: qsTr("Previous track"), group: qsTr("Media"), icon: "previous", shortcut: true },
        { id: "volumeUp", label: qsTr("Volume up"), group: qsTr("Media"), icon: "volumeUp", shortcut: true },
        { id: "volumeDown", label: qsTr("Volume down"), group: qsTr("Media"), icon: "volumeDown", shortcut: true },

        { id: "focus", label: qsTr("Start or stop focus"), group: qsTr("System"), icon: "focus", shortcut: true },
        { id: "dnd", label: qsTr("Do not disturb"), group: qsTr("System"), icon: "dnd", shortcut: true }
    ]

    /**
     * The pointer triggers, in the order the settings page lists them.
     * `fallback` is the default written in config.cpp.
     */
    readonly property var triggers: [
        { key: "click", label: qsTr("Click"), fallback: "expand" },
        { key: "doubleClick", label: qsTr("Double click"), fallback: "none" },
        { key: "middleClick", label: qsTr("Middle click"), fallback: "quickActionsOrPlayPause" },
        { key: "rightClick", label: qsTr("Right click"), fallback: "settings" },
        { key: "longPress", label: qsTr("Press and hold"), fallback: "quickActions" },
        { key: "scrollUp", label: qsTr("Scroll up"), fallback: "volumeUp" },
        { key: "scrollDown", label: qsTr("Scroll down"), fallback: "volumeDown" },
        { key: "hover", label: qsTr("Rest the pointer"), fallback: "peek" }
    ]

    /** Actions a key combination can be bound to. */
    readonly property var shortcutActions: all.filter(a => a.shortcut)
    readonly property var routineActionIds: [
        "expand", "collapse", "settings", "playPause", "next", "previous",
        "volumeUp", "volumeDown", "focus", "dnd"
    ]
    readonly property var routineSettingKeys: [
        "notifications.dnd", "focus.intention", "media.showOnPlay",
        "modules.systemWatch", "island.hideMode"
    ]

    function validateRoutine(routine) {
        if (!routine || typeof routine.name !== "string"
                || routine.name.trim().length === 0 || routine.name.trim().length > 40) {
            return qsTr("Give the routine a name (up to 40 characters).")
        }
        if (!Array.isArray(routine.apps) || routine.apps.length > 6
                || routine.apps.some(id => typeof id !== "string"
                                      || !/^[A-Za-z0-9][A-Za-z0-9._-]*\.desktop$/.test(id))) {
            return qsTr("Applications must be desktop-file IDs ending in .desktop (up to 6).")
        }
        if (!Array.isArray(routine.actions) || routine.actions.length > 8
                || routine.actions.some(id => !routineActionIds.includes(id))) {
            return qsTr("Choose up to 8 supported Atoll actions.")
        }
        const settings = routine.settings ?? ({})
        if (typeof settings !== "object" || Array.isArray(settings)
                || Object.keys(settings).some(key => !routineSettingKeys.includes(key))) {
            return qsTr("One or more settings cannot be changed by a routine.")
        }
        for (const key of Object.keys(settings)) {
            const value = settings[key]
            if (key === "focus.intention") {
                if (typeof value !== "string" || value.length > 120) {
                    return qsTr("Focus intention must be text of at most 120 characters.")
                }
            } else if (key === "island.hideMode") {
                if (!["none", "dodge", "autohide"].includes(value)) {
                    return qsTr("Choose a valid island visibility mode.")
                }
            } else if (typeof value !== "boolean") {
                return qsTr("The selected settings require true or false values.")
            }
        }
        if (routine.apps.length === 0 && routine.actions.length === 0
                && Object.keys(settings).length === 0) {
            return qsTr("Add at least one application, action, or setting.")
        }
        return ""
    }

    function find(id) {
        for (const a of all) {
            if (a.id === id) {
                return a
            }
        }
        return all[0]
    }

    function label(id) {
        return find(id).label
    }
}
