// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick
import Atoll

Item {
    id: cards

    readonly property var readings: {
        const all = [
            { key: "showCpu", label: qsTr("CPU"), percent: App.systemWatch.cpu },
            { key: "showMemory", label: qsTr("Memory"),
              percent: App.systemWatch.memTotal > 0
                       ? 100 * App.systemWatch.memUsed / App.systemWatch.memTotal : 0 },
            { key: "showStorage", label: qsTr("Home storage"),
              percent: App.systemWatch.storageTotal > 0
                       ? 100 * App.systemWatch.storageUsed / App.systemWatch.storageTotal : 0 }
        ]
        if (App.battery.present) {
            all.push({ key: "showBattery", label: qsTr("Battery"), percent: App.battery.percent })
        }
        return all.filter(item => Cfg.get("systemWatch." + item.key, true))
    }

    implicitHeight: visible ? 58 : 0
    visible: readings.length > 0

    Row {
        anchors.fill: parent
        spacing: 8

        Repeater {
            model: cards.readings

            delegate: Rectangle {
                required property var modelData
                width: (parent.width - 8 * (cards.readings.length - 1)) / cards.readings.length
                height: 58
                radius: 12
                color: Theme.tint(0.06)

                Column {
                    anchors.fill: parent
                    anchors.margins: 9
                    spacing: 5
                    Row {
                        width: parent.width
                        Text {
                            width: parent.width - valueText.implicitWidth
                            text: modelData.label
                            color: Theme.muted
                            font.family: Theme.fontFamily
                            font.pixelSize: Theme.size(10)
                            elide: Text.ElideRight
                        }
                        Text {
                            id: valueText
                            text: Math.round(modelData.percent) + "%"
                            color: Theme.foreground
                            font.family: Theme.fontFamily
                            font.pixelSize: Theme.size(10)
                            font.weight: Font.DemiBold
                        }
                    }
                    Rectangle {
                        width: parent.width
                        height: 5
                        radius: 3
                        color: Theme.tint(0.1)
                        Rectangle {
                            width: parent.width * Math.max(0, Math.min(1, modelData.percent / 100))
                            height: parent.height
                            radius: parent.radius
                            color: modelData.percent >= 90 ? Theme.critical : Theme.accent
                        }
                    }
                }
            }
        }
    }
}
