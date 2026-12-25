import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

Dialog {
    id: dialog
    title: qsTr("Connection")
    anchors.centerIn: Overlay.overlay
    width: 400
    padding: Theme.gutter
    topPadding: 0
    modal: true
    focus: true
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside
    onOpened: ipInput.forceActiveFocus()

    background: Rectangle {
        color: Theme.panel
        radius: Theme.panelRadius
        border.color: Theme.panelBorder
    }

    header: RowLayout {
        implicitHeight: Theme.headerHeight
        Label {
            Layout.fillWidth: true
            Layout.leftMargin: Theme.gutter
            text: dialog.title
            font.pixelSize: Theme.titleSize
            font.bold: true
            color: Theme.text
        }
        ToolButton {
            Layout.rightMargin: Theme.panelSpacing
            text: "×"
            font.pixelSize: 22
            Accessible.name: qsTr("Close")
            onClicked: dialog.close()
        }
    }

    contentItem: GridLayout {
        columns: 2
        columnSpacing: Theme.gutter
        rowSpacing: 11

        Label {
            id: ipLabel
            text: qsTr("IP")
            color: Theme.label
        }
        CustomTextField {
            id: ipInput
            objectName: "ipInput"
            Layout.fillWidth: true
            Accessible.name: ipLabel.text
            placeholderText: "127.0.0.1"
        }

        Label {
            id: portLabel
            text: qsTr("Port")
            color: Theme.label
        }
        CustomTextField {
            objectName: "portInput"
            Layout.fillWidth: true
            Accessible.name: portLabel.text
            placeholderText: "8080"
        }

        RowLayout {
            Layout.columnSpan: 2
            Layout.fillWidth: true
            Layout.topMargin: 4
            spacing: 9

            CustomButton {
                objectName: "connectButton"
                Layout.fillWidth: true
                Layout.preferredWidth: 1
                text: qsTr("Connect")
            }
            CustomButton {
                objectName: "disconnectButton"
                Layout.fillWidth: true
                Layout.preferredWidth: 1
                text: qsTr("Disconnect")
            }
        }
    }
}
