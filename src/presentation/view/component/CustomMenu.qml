import QtQuick
import QtQuick.Controls.Basic

Menu {
    padding: 5
    delegate: CustomMenuItem {}

    background: Rectangle {
        implicitWidth: 208
        radius: Theme.panelRadius
        color: Theme.menu
        border.color: Theme.fieldEdge
    }
}
