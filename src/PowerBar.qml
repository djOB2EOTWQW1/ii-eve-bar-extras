import QtQuick
import qs.modules.common

// Horizontal "power" bar component.
Loader {
    id: root
    property string extensionId: ""
    property color onActivatedColor

    active: true
    sourceComponent: Config.options.bar.styles.power === "expressive" ? expressiveComp : normalComp

    Component { id: normalComp; PowerButton {} }
    Component { id: expressiveComp; ExpressivePowerButton {} }

    onLoaded: if (item && "onActivatedColor" in item) item.onActivatedColor = Qt.binding(() => root.onActivatedColor)
}
