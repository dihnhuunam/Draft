import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Controls.impl as Impl

MenuItem {
    id: entry
    implicitHeight: Theme.buttonHeight
    horizontalPadding: 12
    spacing: 10
    font.pixelSize: Theme.textSize
    icon.width: 18
    icon.height: 18
    icon.color: checked || highlighted ? Theme.accent : Theme.label
    palette.windowText: Theme.text
    indicator: null

    background: Rectangle {
        radius: Theme.radius
        color: entry.down ? Theme.field : entry.highlighted ? Theme.fieldHover : "transparent"

        Impl.IconImage {
            visible: entry.checked
            anchors.right: parent.right
            anchors.rightMargin: entry.rightPadding
            anchors.verticalCenter: parent.verticalCenter
            source: "qrc:/asset/check.svg"
            sourceSize: Qt.size(18, 18)
            color: Theme.accent
        }
    }
}
