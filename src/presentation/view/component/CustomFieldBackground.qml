import QtQuick

Rectangle {
    required property bool focused
    required property bool hovered
    property bool invalid: false

    radius: Theme.radius
    color: hovered && !focused ? Theme.fieldHover : Theme.field
    border.width: focused || invalid ? 2 : 1
    border.color: invalid ? Theme.error : focused ? Theme.accent : hovered ? Theme.hoverEdge : Theme.fieldEdge
    Behavior on border.color { ColorAnimation { duration: Theme.transitionDuration } }
}
