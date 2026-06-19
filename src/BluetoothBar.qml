import QtQuick
import qs.modules.common

// Horizontal "bluetooth_devices" bar component.
Loader {
    id: root
    property string extensionId: ""
    property color onActivatedColor

    active: true
    sourceComponent: Config.options.bar.styles.bluetooth === "expressive" ? expressiveComp : normalComp

    Component { id: normalComp; BluetoothDevicesWidget { vertical: false } }
    Component { id: expressiveComp; ExpressiveBluetoothDevices { vertical: false } }

    onLoaded: if (item && "onActivatedColor" in item) item.onActivatedColor = Qt.binding(() => root.onActivatedColor)
}
