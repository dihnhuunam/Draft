import QtQuick
import QtQuick.Controls.Basic

TextField {
    id: control
    property string suffix: ""
    property string errorMessage: ""

    implicitHeight: Theme.controlHeight
    font.pixelSize: Theme.textSize
    color: Theme.text
    leftPadding: 12
    rightPadding: suffix ? unit.width + 18 : 12
    selectByMouse: true
    ToolTip.visible: activeFocus && errorMessage.length > 0
    ToolTip.text: errorMessage

    Label {
        id: unit
        anchors.right: parent.right
        anchors.rightMargin: 12
        anchors.verticalCenter: parent.verticalCenter
        text: control.suffix
        color: Theme.secondary
        font.pixelSize: Theme.unitSize
    }

    background: CustomFieldBackground {
        focused: control.activeFocus
        hovered: control.hovered
        invalid: control.errorMessage.length > 0
    }
}
