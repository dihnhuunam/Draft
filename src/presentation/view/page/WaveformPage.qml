import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts

Item {
    id: page

    readonly property WaveformViewModel viewModel: waveformViewModel

    RowLayout {
        anchors.fill: parent
        anchors.margins: Theme.panelSpacing
        spacing: Theme.panelSpacing

        ColumnLayout {
            Layout.preferredWidth: 480
            Layout.fillWidth: false
            Layout.fillHeight: true
            spacing: Theme.panelSpacing

            ChannelMonitorPanel {
                viewModel: page.viewModel
                Layout.fillWidth: true
            }

            CustomPanel {
                Layout.fillWidth: true
                Layout.fillHeight: true

                WaveformDisplayPanel {
                    anchors.fill: parent
                    viewModel: page.viewModel
                }
            }
        }

        ColumnLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: Theme.panelSpacing

            CustomPlotPanel {
                title: qsTr("Time Scope")
                Layout.fillWidth: true
                Layout.fillHeight: true
            }
            CustomPlotPanel {
                title: qsTr("Spectrum Analyzer")
                Layout.fillWidth: true
                Layout.fillHeight: true
            }
        }
    }

    MouseArea {
        onWheel: wheel => wheel.accepted = false
        anchors.fill: parent
        onPressed: mouse => {
            mouse.accepted = false
            const editor = page.Window.activeFocusItem
            if ((editor instanceof TextField || editor instanceof ComboBox)
                    && !editor.contains(editor.mapFromItem(page, mouse.x, mouse.y)))
                page.forceActiveFocus()
        }
    }
}
