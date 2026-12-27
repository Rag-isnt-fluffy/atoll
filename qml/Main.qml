// SPDX-FileCopyrightText: 2026 The Atoll contributors
// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick
import QtQml
import Atoll

/**
 * One island per output the user asked for.
 *
 * `App.shell.targets` resolves "primary" and "all" against the outputs that
 * actually exist right now, so plugging in a monitor, unplugging one, or
 * moving the primary output adds and removes islands by itself.
 */
Item {
    property bool cpuAlerted: false
    property bool memoryAlerted: false
    property bool storageAlerted: false
    property bool batteryAlerted: false

    function checkThreshold(key, active, value, threshold, icon, label) {
        const exceeded = active && value >= threshold
        if (exceeded && !root[key]) {
            App.ipc.showText(icon, qsTr("%1 is above its alert threshold").arg(label))
        }
        root[key] = exceeded
    }

    id: root

    Binding {
        target: App.systemWatch
        property: "active"
        value: Cfg.get("modules.systemWatch", true)
        restoreMode: Binding.RestoreNone
    }

    Connections {
        target: App.systemWatch
        function onUpdated() {
            const enabled = Cfg.get("modules.systemWatch", true)
            const memoryPercent = App.systemWatch.memTotal > 0
                                  ? 100 * App.systemWatch.memUsed / App.systemWatch.memTotal : 0
            const storagePercent = App.systemWatch.storageTotal > 0
                                   ? 100 * App.systemWatch.storageUsed / App.systemWatch.storageTotal : 0
            root.checkThreshold("cpuAlerted", enabled, App.systemWatch.cpu,
                                Cfg.get("systemWatch.cpuThreshold", 90), "utilities-system-monitor",
                                qsTr("CPU usage"))
            root.checkThreshold("memoryAlerted", enabled, memoryPercent,
                                Cfg.get("systemWatch.memoryThreshold", 90), "memory",
                                qsTr("Memory usage"))
            root.checkThreshold("storageAlerted", enabled, storagePercent,
                                Cfg.get("systemWatch.storageThreshold", 90), "drive-harddisk",
                                qsTr("Home storage"))
        }
    }

    Connections {
        target: App.battery
        function onChanged() {
            const low = Cfg.get("modules.systemWatch", true) && App.battery.present
                        && !App.battery.charging
                        && App.battery.percent <= Cfg.get("systemWatch.batteryThreshold", 15)
            if (low && !root.batteryAlerted) {
                App.ipc.showText("battery-low", qsTr("Battery is low: %1%").arg(App.battery.percent))
            }
            root.batteryAlerted = low
        }
    }

    Connections {
        target: App.config
        function onChanged() {
            if (!Cfg.get("modules.systemWatch", true)) {
                root.cpuAlerted = false
                root.memoryAlerted = false
                root.storageAlerted = false
                root.batteryAlerted = false
            }
        }
    }

    Instantiator {
        id: islands

        model: App.shell.targets

        delegate: IslandWindow {
            required property string modelData
            screenName: modelData
        }

        onObjectAdded: (index, object) => {
            if (App.debugState) {
                console.warn("atoll: island added on", App.shell.targets[index])
            }
        }
    }

}
