import QtQuick
import QtQuick.Controls.Basic

ApplicationWindow {
    id: window
    width: 1280
    height: 960
    minimumWidth: 800
    minimumHeight: 600
    visible: true
    title: qsTr("Waveform")
    color: Theme.divider
    palette: Theme.controls
    font.family: Theme.fontFamily
    font.pixelSize: Theme.textSize

    ActionGroup { id: themeActions }

    menuBar: CustomMenuBar {
        CustomMenu {
            title: qsTr("File")
            Action {
                text: qsTr("Exit")
                icon.source: "qrc:/asset/logout.svg"
                onTriggered: window.close()
            }
        }
        CustomMenu {
            title: qsTr("View")
            Action {
                text: qsTr("Light mode")
                icon.source: "qrc:/asset/sun.svg"
                ActionGroup.group: themeActions
                checkable: true
                checked: !Theme.darkMode
                onTriggered: Theme.darkMode = false
            }
            Action {
                text: qsTr("Dark mode")
                icon.source: "qrc:/asset/moon.svg"
                ActionGroup.group: themeActions
                checkable: true
                checked: Theme.darkMode
                onTriggered: Theme.darkMode = true
            }
        }
        CustomMenu {
            title: qsTr("Tool")
            Action {
                text: connectionPanel.title
                icon.source: "qrc:/asset/plug.svg"
                onTriggered: connectionPanel.open()
            }
            Action {
                text: qsTr("Debug")
                icon.source: "qrc:/asset/bug.svg"
            }
        }
        CustomMenu {
            title: qsTr("Help")
            enabled: count > 0
        }
    }

    ConnectionPanel { id: connectionPanel }

    StackView {
        id: stackView
        anchors.fill: parent
        initialItem: WaveformPage {}
    }
}
