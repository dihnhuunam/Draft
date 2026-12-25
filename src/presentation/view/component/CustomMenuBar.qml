import QtQuick
import QtQuick.Controls.Basic

MenuBar {
    leftPadding: Theme.panelSpacing
    topPadding: 4
    bottomPadding: 4
    spacing: 2
    background: Rectangle { color: Theme.panel }

    delegate: MenuBarItem {
        id: entry
        implicitHeight: Theme.controlHeight
        horizontalPadding: 14
        hoverEnabled: true
        font.pixelSize: Theme.textSize
        palette.buttonText: !enabled ? Theme.secondary : highlighted ? Theme.accent : Theme.text
        background: Rectangle {
            radius: Theme.radius
            color: entry.highlighted || entry.down ? Theme.button
                   : entry.hovered && entry.enabled ? Theme.fieldHover : "transparent"
            Behavior on color { ColorAnimation { duration: Theme.transitionDuration } }
        }
    }
}
