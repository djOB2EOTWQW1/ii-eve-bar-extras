import QtQuick
import qs.modules.common

// Horizontal "keyboard_layout" bar component.
Loader {
    id: root
    property string extensionId: ""
    property color onActivatedColor

    active: true
    sourceComponent: Config.options.bar.styles.keyboard === "expressive" ? expressiveComp : normalComp

    Component { id: normalComp; KeyboardLayoutWidget { vertical: false } }
    Component { id: expressiveComp; ExpressiveKeyboardLayout { vertical: false } }

    onLoaded: if (item && "onActivatedColor" in item) item.onActivatedColor = Qt.binding(() => root.onActivatedColor)
}
