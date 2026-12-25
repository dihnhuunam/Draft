pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

CustomPanel {
    id: panel
    required property WaveformViewModel viewModel
    verticalPadding: 16

    ColumnLayout {
        anchors.fill: parent
        spacing: Theme.panelSpacing

        RowLayout {
            Layout.fillWidth: true
            Label {
                Layout.fillWidth: true
                text: qsTr("Channel")
                font.pixelSize: Theme.titleSize
                font.bold: true
                color: Theme.text
            }
            Label {
                text: qsTr("Not connected")
                font.pixelSize: Theme.unitSize
                color: Theme.secondary
            }
        }

        GridLayout {
            Layout.fillWidth: true
            columns: 2
            rowSpacing: Theme.panelSpacing
            columnSpacing: Theme.panelSpacing

            Repeater {
                model: panel.viewModel.channels
                delegate: Rectangle {
                    id: channel
                    required property string modelData
                    Layout.fillWidth: true
                    Layout.preferredWidth: 1
                    implicitHeight: details.implicitHeight + 20
                    color: Theme.panel
                    border.color: Theme.panelBorder
                    radius: Theme.radius

                    GridLayout {
                        id: details
                        anchors.fill: parent
                        anchors.margins: 10
                        columns: 2
                        rowSpacing: 6

                        Label {
                            Layout.fillWidth: true
                            text: channel.modelData
                            color: Theme.text
                            font.weight: Font.DemiBold
                        }
                        Label {
                            Layout.alignment: Qt.AlignRight
                            text: qsTr("Offline")
                            color: Theme.secondary
                            font.pixelSize: Theme.unitSize
                        }
                        Label {
                            text: qsTr("Waveform")
                            color: Theme.secondary
                            font.pixelSize: Theme.unitSize
                        }
                        Label {
                            Layout.alignment: Qt.AlignRight
                            text: "—"
                            color: Theme.label
                        }
                    }
                }
            }
        }
    }
}
