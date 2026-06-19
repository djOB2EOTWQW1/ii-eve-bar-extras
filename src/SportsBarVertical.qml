import QtQuick
import qs.modules.common

// Vertical "sports" bar component.
Loader {
    id: root
    property string extensionId: ""
    property color onActivatedColor

    active: true
    sourceComponent: Config.options.bar.styles.sports === "expressive" ? expressiveComp : normalComp

    Component { id: normalComp; Sports {} }
    Component { id: expressiveComp; ExpressiveSports { vertical: true } }

    onLoaded: if (item && "onActivatedColor" in item) item.onActivatedColor = Qt.binding(() => root.onActivatedColor)
}
