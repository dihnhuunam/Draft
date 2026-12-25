import QtQuick
import QtQuick.Controls.Basic

Button {
    id: control
    implicitHeight: Theme.buttonHeight
    padding: 0
    spacing: 7
    hoverEnabled: true
    font.pixelSize: Theme.textSize
    font.weight: Font.DemiBold
    icon.width: 18
    icon.height: 18
    palette.brightText: Theme.accentText

    background: Rectangle {
        radius: Theme.radius
        color: control.highlighted
               ? (control.down ? Theme.accentPressed : control.hovered ? Theme.accentHover : Theme.accent)
               : (control.down ? Theme.field : control.hovered ? Theme.fieldHover : Theme.button)
        border.width: control.visualFocus ? 2 : 1
        border.color: control.visualFocus ? Theme.text : control.highlighted ? color : Theme.fieldEdge
        Behavior on color { ColorAnimation { duration: Theme.transitionDuration } }
    }
}
