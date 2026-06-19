import QtQuick
import qs.modules.common

// Vertical "bluetooth_devices" bar component.
Loader {
    id: root
    property string extensionId: ""
    property color onActivatedColor

    active: true
    sourceComponent: Config.options.bar.styles.bluetooth === "expressive" ? expressiveComp : normalComp

    Component { id: normalComp; VerticalBluetoothDevicesWidget {} }
    Component { id: expressiveComp; ExpressiveBluetoothDevices { vertical: true } }

    onLoaded: if (item && "onActivatedColor" in item) item.onActivatedColor = Qt.binding(() => root.onActivatedColor)
}
