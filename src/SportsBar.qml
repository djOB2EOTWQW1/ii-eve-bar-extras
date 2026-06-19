import QtQuick
import qs.modules.common

// Horizontal "sports" bar component. Bakes the expressive-style selection
// (formerly handled by BarComponent) so it works as a standalone extension.
Loader {
    id: root
    property string extensionId: ""
    property color onActivatedColor

    active: true
    sourceComponent: Config.options.bar.styles.sports === "expressive" ? expressiveComp : normalComp

    Component { id: normalComp; Sports {} }
    Component { id: expressiveComp; ExpressiveSports { vertical: false } }

    onLoaded: if (item && "onActivatedColor" in item) item.onActivatedColor = Qt.binding(() => root.onActivatedColor)
}
