import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic

RowLayout {
    id: field
    required property var parameter
    readonly property string key: parameter.key
    readonly property real value: parameter.value
    readonly property var options: parameter.options
    signal valueEdited(real newValue)
    signal focusRequested()

    function optionLabel(option: string): string {
        switch (option) {
        case "Rectangular": return qsTr("Rectangular")
        case "Down": return qsTr("Down")
        case "Up": return qsTr("Up")
        case "Positive": return qsTr("Positive")
        case "Symmetric": return qsTr("Symmetric")
        case "Gaussian": return qsTr("Gaussian")
        case "Frank": return qsTr("Frank")
        case "P4": return qsTr("P4")
        case "Barker": return qsTr("Barker")
        default: return option
        }
    }

    // Scale SI values for display only.
    readonly property var spec: {
        switch (key) {
        case "channel": return { name: qsTr("Channel") }
        case "sampleRate": return { name: qsTr("Sample Rate"), unit: "MHz", scale: 1e-6 }
        case "pulseRepetitionInterval": return { name: qsTr("Repetition Interval"), unit: "µs", scale: 1e6 }
        case "pulseRepetitionFrequency": return { name: qsTr("Repetition Frequency"), unit: "kHz", scale: 1e-3 }
        case "dutyCycle": return { name: qsTr("Duty Cycle"), unit: "%", scale: 100 }
        case "numberOfPulses": return { name: qsTr("Number of Pulses"), count: true }
        case "pulseWidth": return { name: qsTr("Pulse Width"), unit: "µs", scale: 1e6 }
        case "propagationSpeed": return { name: qsTr("Propagation Speed"), unit: "m/s" }
        case "frequencyOffset": return { name: qsTr("Frequency Offset"), unit: "kHz", scale: 1e-3 }
        case "sweepTime": return { name: qsTr("Sweep Time"), unit: "ms", scale: 1e3 }
        case "sweepBandwidth": return { name: qsTr("Sweep Bandwidth"), unit: "kHz", scale: 1e-3 }
        case "sweepDirection": return { name: qsTr("Sweep Direction") }
        case "sweepInterval": return { name: qsTr("Sweep Interval") }
        case "envelope": return { name: qsTr("Envelope") }
        case "numberOfSteps": return { name: qsTr("Number of Steps"), count: true }
        case "code": return { name: qsTr("Code") }
        case "chipWidth": return { name: qsTr("Chip Width"), unit: "µs", scale: 1e6 }
        case "numberOfChips": return { name: qsTr("Number of Chips"), count: true }
        case "numSweeps": return { name: qsTr("Number of Sweeps"), count: true }
        default: return { name: key }
        }
    }
    readonly property real scale: spec.scale || 1
    readonly property string formatted: String(Number((value * scale).toPrecision(12)))

    height: Theme.rowHeight
    spacing: 6
    Label {
        Layout.fillWidth: true
        text: field.spec.name
        font.pixelSize: Theme.textSize
        color: Theme.label
    }
    CustomTextField {
        id: input
        objectName: field.key
        visible: field.options.length === 0
        Layout.preferredWidth: field.width * 0.45
        suffix: field.spec.unit || ""
        Accessible.name: field.spec.name + " " + suffix
        text: field.formatted
        readonly property real number: Number(text.trim().replace(",", "."))
        errorMessage: {
            if (!text.trim() || !isFinite(number) || !isFinite(number / field.scale))
                return qsTr("Enter a finite number")
            if (field.spec.count && (!Number.isInteger(number) || number < 0 || number > 2147483647))
                return qsTr("Enter a non-negative integer")
            if (field.key === "dutyCycle" && (number <= 0 || number > 100))
                return qsTr("Enter a percentage above 0 and up to 100")
            if (!field.spec.count && field.key !== "frequencyOffset" && number <= 0)
                return qsTr("Enter a positive value")
            return ""
        }
        onActiveFocusChanged: if (activeFocus) field.focusRequested()
        onEditingFinished: {
            if (text !== field.formatted && !errorMessage)
                field.valueEdited(Number((number / field.scale).toPrecision(14)))
            text = Qt.binding(() => field.formatted)
        }
        Keys.onEscapePressed: text = Qt.binding(() => field.formatted)
    }
    CustomComboBox {
        id: choice
        objectName: field.key + "Choice"
        visible: field.options.length > 0
        Layout.preferredWidth: field.width * 0.45
        Accessible.name: field.spec.name
        model: field.options.map(option => field.optionLabel(option))
        currentIndex: visible ? field.value : -1
        onActivated: index => field.valueEdited(index)
        onActiveFocusChanged: if (activeFocus) field.focusRequested()
    }
}
