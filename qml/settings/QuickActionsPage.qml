// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick
import QtQuick.Controls.Basic
import Atoll

SettingsPage {
    id: page

    title: qsTr("Quick Actions")
    description: qsTr("Search built-in actions or create reviewed routines. Routines only launch installed desktop apps, run named Atoll actions, and change a small allowlist of settings.")

    property string status: ""
    property bool statusError: false
    readonly property var routines: Cfg.get("quickActions.routines", [])

    function addRoutine() {
        let settings
        try {
            settings = JSON.parse(settingsInput.text || "{}")
        } catch (error) {
            statusError = true
            status = qsTr("Settings must be a valid JSON object.")
            return
        }

        const candidate = {
            name: nameInput.text.trim(),
            apps: appsInput.text.split(",").map(item => item.trim()).filter(item => item.length > 0),
            actions: actionsInput.text.split(",").map(item => item.trim()).filter(item => item.length > 0),
            settings: settings
        }
        const invalid = Actions.validateRoutine(candidate)
        if (invalid.length > 0) {
            statusError = true
            status = invalid
            return
        }
        if (routines.some(item => item.name.toLowerCase() === candidate.name.toLowerCase())) {
            statusError = true
            status = qsTr("A routine with that name already exists.")
            return
        }

        const updated = routines.slice()
        updated.push(candidate)
        Cfg.set("quickActions.routines", updated)
        nameInput.text = ""
        appsInput.text = ""
        actionsInput.text = ""
        settingsInput.text = "{}"
        statusError = false
        status = qsTr("Routine saved. It will show a review before running.")
    }

    SettingsGroup {
        title: qsTr("Create a routine")
        footer: qsTr("Applications use installed desktop-file IDs, not shell commands. Actions are comma-separated IDs from docs/controls.md. Settings must be a JSON object using the supported keys shown below.")

        TextField {
            id: nameInput
            width: 480
            placeholderText: qsTr("Routine name")
        }
        TextField {
            id: appsInput
            width: 480
            placeholderText: "Applications: org.kde.kate.desktop, org.kde.konsole.desktop"
        }
        TextField {
            id: actionsInput
            width: 480
            placeholderText: "Actions: focus, dnd"
        }
        TextArea {
            id: settingsInput
            width: 480
            height: 76
            text: "{}"
            color: Skin.text
            placeholderText: '{"notifications.dnd": true}'
            font.family: "monospace"
            font.pixelSize: 11
            background: Rectangle {
                radius: Skin.radius
                color: Skin.field
                border.color: settingsInput.activeFocus ? Skin.accent : Skin.line
            }
        }
        Text {
            width: 480
            text: qsTr("Allowed settings: notifications.dnd, focus.intention, media.showOnPlay, modules.systemWatch, island.hideMode")
            color: Skin.muted
            font.pixelSize: 11
            wrapMode: Text.Wrap
        }
        Row {
            spacing: 8
            PushButton {
                text: qsTr("Save routine")
                onClicked: page.addRoutine()
            }
            Text {
                anchors.verticalCenter: parent.verticalCenter
                text: page.status
                color: page.statusError ? Skin.critical : Skin.muted
                font.pixelSize: 11
                wrapMode: Text.Wrap
            }
        }
    }

    SettingsGroup {
        title: qsTr("Saved routines")

        Repeater {
            model: page.routines

            delegate: SettingRow {
                required property var modelData
                label: modelData.name
                description: qsTr("%1 app(s), %2 action(s), %3 setting(s)")
                             .arg(modelData.apps.length)
                             .arg(modelData.actions.length)
                             .arg(Object.keys(modelData.settings ?? {}).length)

                PushButton {
                    text: qsTr("Remove")
                    onClicked: Cfg.set("quickActions.routines",
                                       page.routines.filter(item => item.name !== modelData.name))
                }
            }
        }
        Text {
            visible: page.routines.length === 0
            text: qsTr("No routines yet.")
            color: Skin.muted
            font.pixelSize: 11
        }
    }
}
