// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick
import QtQuick.Controls.Basic
import Atoll

Item {
    id: view

    property var keyboardWindow: null
    property string query: ""
    property var selectedRoutine: null
    property string error: ""
    signal dismissRequested()

    readonly property var routines: Cfg.get("quickActions.routines", [])
    readonly property var results: {
        const text = query.trim().toLowerCase()
        const actions = Actions.all
                .filter(action => action.id !== "none" && action.id !== "peek")
                .map(action => ({ kind: "action", id: action.id, label: action.label,
                                  detail: action.group }))
        const userRoutines = routines.map(routine => ({
            kind: "routine", id: routine.name, label: routine.name,
            detail: qsTr("User routine"), routine: routine
        }))
        return actions.concat(userRoutines).filter(item =>
            text.length === 0 || (item.label + " " + item.detail).toLowerCase().includes(text))
    }

    implicitWidth: Math.min(Cfg.maxWidth, 440)
    implicitHeight: Math.min(520, content.implicitHeight + 32)
    Component.onCompleted: {
        if (keyboardWindow) App.shell.setKeyboardFocus(keyboardWindow, true)
        Qt.callLater(search.forceActiveFocus)
    }
    Component.onDestruction: if (keyboardWindow) App.shell.setKeyboardFocus(keyboardWindow, false)

    Column {
        id: content
        x: 20
        y: 16
        width: parent.width - 40
        spacing: 10

        Row {
            width: parent.width
            Text {
                width: parent.width - closeButton.width
                text: view.selectedRoutine ? qsTr("Review routine") : qsTr("Quick Actions")
                color: Theme.foreground
                font.family: Theme.fontFamily
                font.pixelSize: Theme.size(14)
                font.weight: Font.DemiBold
                anchors.verticalCenter: parent.verticalCenter
            }
            PillButton {
                id: closeButton
                label: "×"
                implicitWidth: 28
                implicitHeight: 26
                fill: "transparent"
                onClicked: view.dismissRequested()
            }
        }

        TextField {
            id: search
            width: parent.width
            height: 36
            visible: !view.selectedRoutine
            placeholderText: qsTr("Search actions and routines")
            text: view.query
            onTextChanged: view.query = text
            color: Theme.foreground
            placeholderTextColor: Theme.muted
            font.family: Theme.fontFamily
            font.pixelSize: Theme.size(12)
            background: Rectangle {
                radius: 10
                color: Theme.tint(0.06)
                border.color: search.activeFocus ? Theme.accent : "transparent"
            }
            onActiveFocusChanged: if (view.keyboardWindow) {
                App.shell.setKeyboardFocus(view.keyboardWindow, activeFocus)
            }
            TapHandler {
                onTapped: {
                    if (view.keyboardWindow) App.shell.setKeyboardFocus(view.keyboardWindow, true)
                    search.forceActiveFocus()
                }
            }
            Keys.onEscapePressed: view.dismissRequested()
        }

        ListView {
            width: parent.width
            height: view.selectedRoutine ? 0 : Math.min(300, contentHeight)
            visible: !view.selectedRoutine
            clip: true
            spacing: 4
            model: view.results

            delegate: Rectangle {
                required property var modelData
                width: ListView.view.width
                height: 42
                radius: 10
                color: hover.hovered ? Theme.tint(0.1) : Theme.tint(0.04)
                Row {
                    anchors.fill: parent
                    anchors.margins: 10
                    Text {
                        width: parent.width - 94
                        text: modelData.label
                        color: Theme.foreground
                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.size(12)
                        elide: Text.ElideRight
                        anchors.verticalCenter: parent.verticalCenter
                    }
                    Text {
                        width: 84
                        text: modelData.detail
                        color: Theme.muted
                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.size(10)
                        elide: Text.ElideRight
                        horizontalAlignment: Text.AlignRight
                        anchors.verticalCenter: parent.verticalCenter
                    }
                }
                HoverHandler { id: hover }
                TapHandler {
                    onTapped: {
                        if (modelData.kind === "routine") {
                            view.selectedRoutine = modelData.routine
                            view.error = Actions.validateRoutine(modelData.routine)
                        } else {
                            view.dismissRequested()
                            App.ipc.action(modelData.id)
                        }
                    }
                }
            }
        }

        Column {
            width: parent.width
            visible: view.selectedRoutine !== null
            spacing: 8
            Text {
                width: parent.width
                text: {
                    const routine = view.selectedRoutine
                    if (!routine) return ""
                    const lines = []
                    for (const app of (routine.apps ?? [])) lines.push(qsTr("Open %1").arg(app))
                    for (const action of (routine.actions ?? [])) lines.push(Actions.label(action))
                    for (const key of Object.keys(routine.settings ?? {})) {
                        lines.push(key + " → " + JSON.stringify(routine.settings[key]))
                    }
                    return lines.join("\n")
                }
                color: Theme.muted
                font.family: Theme.fontFamily
                font.pixelSize: Theme.size(11)
                wrapMode: Text.Wrap
            }
            Text {
                width: parent.width
                visible: view.error.length > 0
                text: view.error
                color: Theme.critical
                font.family: Theme.fontFamily
                font.pixelSize: Theme.size(11)
                wrapMode: Text.Wrap
            }
            Row {
                spacing: 8
                PillButton {
                    label: qsTr("Back")
                    onClicked: { view.selectedRoutine = null; view.error = "" }
                }
                PillButton {
                    label: qsTr("Run routine")
                    accented: true
                    enabled: view.error.length === 0
                    onClicked: {
                        const routine = view.selectedRoutine
                        const invalid = Actions.validateRoutine(routine)
                        if (invalid.length > 0) {
                            view.error = invalid
                            return
                        }
                        for (const app of routine.apps) {
                            if (!App.launchDesktopApp(app)) {
                                view.error = qsTr("Could not launch %1. No routine actions were run.").arg(app)
                                return
                            }
                        }
                        for (const key of Object.keys(routine.settings ?? {})) {
                            Cfg.set(key, routine.settings[key])
                        }
                        for (const action of routine.actions) App.ipc.action(action)
                        view.dismissRequested()
                    }
                }
                PillButton {
                    label: qsTr("Cancel")
                    fill: "transparent"
                    onClicked: view.dismissRequested()
                }
            }
        }
    }
}
