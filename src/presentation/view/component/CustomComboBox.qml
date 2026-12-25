import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Controls.impl as Impl

ComboBox {
    id: control
    implicitHeight: Theme.controlHeight
    font.pixelSize: Theme.textSize
    palette.window: Theme.menu
    background: CustomFieldBackground {
        focused: control.activeFocus || control.down
        hovered: control.hovered
    }

    indicator: Impl.IconImage {
        source: "qrc:/asset/chevron-down.svg"
        sourceSize: Qt.size(18, 18)
        color: Theme.label
        x: control.mirrored ? 8 : control.width - width - 8
        y: (control.height - height) / 2
        rotation: control.down ? 180 : 0
    }
}
