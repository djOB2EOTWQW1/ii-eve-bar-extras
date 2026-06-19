import QtQuick
import qs.modules.common

// Vertical "keyboard_layout" bar component.
Loader {
    id: root
    property string extensionId: ""
    property color onActivatedColor

    active: true
    sourceComponent: Config.options.bar.styles.keyboard === "expressive" ? expressiveComp : normalComp

    Component { id: normalComp; VerticalKeyboardLayoutWidget {} }
    Component { id: expressiveComp; ExpressiveKeyboardLayout { vertical: true } }

    onLoaded: if (item && "onActivatedColor" in item) item.onActivatedColor = Qt.binding(() => root.onActivatedColor)
}
