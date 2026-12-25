import QtQuick
import QtQuick.Controls.Basic

Switch {
    id: control
    implicitHeight: Theme.controlHeight
    implicitWidth: 44
    padding: 0
    hoverEnabled: true

    indicator: Rectangle {
        implicitWidth: 36
        implicitHeight: 20
        anchors.centerIn: parent
        radius: height / 2
        color: control.checked ? Theme.accent : Theme.fieldHover
        border.color: control.visualFocus ? Theme.text
                    : control.checked ? Theme.accent : control.hovered ? Theme.secondary : Theme.hoverEdge

        Rectangle {
            width: 14
            height: width
            radius: width / 2
            x: 3 + control.visualPosition * (parent.width - width - 6)
            anchors.verticalCenter: parent.verticalCenter
            color: control.checked ? Theme.accentText : Theme.text
            Behavior on x {
                enabled: !control.down
                NumberAnimation { duration: Theme.transitionDuration }
            }
        }
    }
}
