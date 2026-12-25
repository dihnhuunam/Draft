pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

ColumnLayout {
    id: page
    required property WaveformViewModel viewModel
    signal resetRequested()
    signal generateRequested()
    signal saveRequested()
    signal applyRequested(int channelNumber, int waveformType)

    spacing: 0

    RowLayout {
        Layout.fillWidth: true
        spacing: 9

        CustomButton {
            Layout.fillWidth: true
            Layout.preferredWidth: 1
            objectName: "resetButton"
            text: qsTr("Reset")
            icon.source: "qrc:/asset/rotate-2.svg"
            onClicked: page.resetRequested()
        }
        CustomButton {
            Layout.fillWidth: true
            Layout.preferredWidth: 1
            objectName: "saveButton"
            text: qsTr("Save")
            icon.source: "qrc:/asset/device-floppy.svg"
            onClicked: page.saveRequested()
        }
        CustomButton {
            Layout.fillWidth: true
            Layout.preferredWidth: 1
            objectName: "generateButton"
            text: qsTr("Generate")
            icon.source: "qrc:/asset/player-play.svg"
            onClicked: page.generateRequested()
        }
        CustomButton {
            Layout.fillWidth: true
            Layout.preferredWidth: 1
            objectName: "applyButton"
            text: qsTr("Apply")
            icon.source: "qrc:/asset/check.svg"
            spacing: 5
            rightPadding: leftPadding + 3
            font.pixelSize: Theme.textSize - 1
            onClicked: {
                const channel = page.viewModel.parameters.find(item => item.key === "channel")
                page.applyRequested(channel.value + 1, page.viewModel.type)
            }
        }
    }

    RowLayout {
        Layout.fillWidth: true
        Layout.topMargin: 14
        Layout.bottomMargin: 14
        spacing: 6

        Label {
            id: typeLabel
            Layout.fillWidth: true
            text: qsTr("Waveform Type")
            color: Theme.text
            font.weight: Font.DemiBold
        }
        CustomComboBox {
            id: waveformType
            objectName: "waveformType"
            Layout.preferredWidth: page.width * 0.45
            Accessible.name: typeLabel.text
            model: page.viewModel.waveformTypes
            currentIndex: page.viewModel.type
            onActivated: index => page.viewModel.type = index
        }
    }

    Rectangle {
        Layout.fillWidth: true
        implicitHeight: 1
        color: Theme.separator
    }

    Flickable {
        id: form
        Layout.topMargin: 8
        Layout.fillHeight: true
        Layout.fillWidth: true
        clip: true
        boundsBehavior: Flickable.StopAtBounds
        contentWidth: width
        contentHeight: fields.height
        ScrollBar.vertical: ScrollBar {}
        Connections {
            target: page.viewModel
            function onTypeChanged() { form.contentY = 0 }
        }

        Column {
            id: fields
            width: form.width
            Repeater {
                id: rows
                // Keep editors alive when only a parameter value changes.
                readonly property var parameters: page.viewModel.parameters
                model: parameters.length
                delegate: WaveformConfigPanel {
                    required property int index
                    width: fields.width
                    parameter: rows.parameters[index]
                    onValueEdited: newValue => page.viewModel.setParameter(index, newValue)
                    onFocusRequested: {
                        if (y < form.contentY)
                            form.contentY = y
                        else if (y + height > form.contentY + form.height)
                            form.contentY = y + height - form.height
                    }
                }
            }
        }
    }
}
