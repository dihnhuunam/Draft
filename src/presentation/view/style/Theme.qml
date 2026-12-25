pragma Singleton

import QtQuick

QtObject {
    id: theme
    property bool darkMode: true

    readonly property color plot: darkMode ? "#171717" : "#ffffff"
    readonly property color grid: darkMode ? "#303030" : "#e6e6e6"
    readonly property color gridCenter: darkMode ? "#424242" : "#cccccc"
    readonly property color panel: darkMode ? "#262626" : "#f2f2f2"
    readonly property color panelBorder: darkMode ? "#494949" : "#bcbcbc"
    readonly property color field: darkMode ? "#1e1e1e" : "#ffffff"
    readonly property color fieldHover: darkMode ? "#414141" : "#eaeaea"
    readonly property color button: darkMode ? "#363636" : "#e6e6e6"
    readonly property color menu: darkMode ? "#303030" : "#ffffff"
    readonly property color divider: darkMode ? "#131313" : "#cccccc"
    readonly property color separator: darkMode ? "#444444" : "#d6d6d6"
    readonly property color fieldEdge: darkMode ? "#505050" : "#a0a0a0"
    readonly property color hoverEdge: darkMode ? "#858585" : "#656565"

    readonly property color text: darkMode ? "#f1f5fa" : "#171b20"
    readonly property color label: darkMode ? "#c9d1dc" : "#30353c"
    readonly property color secondary: darkMode ? "#9baaba" : "#545d65"
    readonly property color accent: darkMode ? "#61debf" : "#006c5b"
    readonly property color accentHover: darkMode ? "#87ebd0" : "#007c69"
    readonly property color accentPressed: darkMode ? "#45c5a7" : "#005448"
    readonly property color accentText: darkMode ? "#082c25" : "#ffffff"
    readonly property color selection: darkMode ? "#25564f" : "#006c5b"
    readonly property color error: darkMode ? "#ff958c" : "#b3261e"

    readonly property string fontFamily: "Lato"
    readonly property int titleSize: 17
    readonly property int buttonHeight: 38
    readonly property int transitionDuration: 90
    readonly property int textSize: 15
    readonly property int unitSize: 13
    readonly property int headerHeight: 54
    readonly property int controlHeight: 32
    readonly property int rowHeight: 38
    readonly property int radius: 6
    readonly property int gutter: 20
    readonly property int panelRadius: 9
    readonly property int panelSpacing: 10

    readonly property Palette controls: Palette {
        window: theme.panel
        windowText: theme.text
        base: theme.field
        text: theme.text
        placeholderText: theme.secondary
        button: theme.field
        buttonText: theme.text
        highlight: theme.selection
        highlightedText: "#f1f5fa"
        brightText: theme.text
        light: theme.selection
        midlight: theme.fieldHover
        mid: theme.hoverEdge
        dark: theme.secondary
        toolTipBase: theme.menu
        toolTipText: theme.text
    }
}
