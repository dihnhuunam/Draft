import QtQuick
import QtQuick.Controls.Basic

CustomPanel {
    id: panel
    topPadding: 0

    // Empty graticule. Data layers can be added above it.
    Canvas {
        id: grid
        anchors.fill: parent

        Connections {
            target: Theme
            function onDarkModeChanged() { grid.requestPaint() }
        }

        onPaint: {
            const ctx = getContext("2d")
            ctx.reset()
            ctx.fillStyle = Theme.plot
            ctx.fillRect(0, 0, width, height)
            ctx.lineWidth = 1
            const rows = 2 * Math.max(1, Math.round(height / 96))
            const columns = 2 * Math.max(2, Math.round(width / 112))
            for (let i = 0; i <= columns; ++i) {
                const x = Math.round(i * (width - 1) / columns) + 0.5
                ctx.strokeStyle = i * 2 === columns ? Theme.gridCenter : Theme.grid
                ctx.beginPath()
                ctx.moveTo(x, 0)
                ctx.lineTo(x, height)
                ctx.stroke()
            }
            for (let j = 0; j <= rows; ++j) {
                const y = Math.round(j * (height - 1) / rows) + 0.5
                ctx.strokeStyle = j * 2 === rows ? Theme.gridCenter : Theme.grid
                ctx.beginPath()
                ctx.moveTo(0, y)
                ctx.lineTo(width, y)
                ctx.stroke()
            }
        }
    }

    header: Label {
        height: Theme.headerHeight
        leftPadding: Theme.gutter
        verticalAlignment: Text.AlignVCenter
        text: panel.title
        font.pixelSize: Theme.titleSize
        font.weight: Font.Bold
        color: Theme.text
    }
}
