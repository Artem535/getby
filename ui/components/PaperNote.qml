import QtQuick
import GetBy

// Paper note taped to the wall: hard pixel slab, tape strip across the top.
PixelPanel {
    id: root

    property string kicker: ""
    property string title: ""
    property string subtitle: ""
    property string limit: ""

    implicitWidth: 172
    implicitHeight: content.implicitHeight + 24

    Rectangle {
        width: 54
        height: 14
        x: (root.width - 8 - width) / 2
        y: -8
        color: Theme.paperEdge
        border.color: Theme.muted
        border.width: 1
        rotation: -1
    }

    Column {
        id: content
        x: 10
        y: 10
        width: parent.width - 20
        spacing: 2

        Text {
            width: parent.width
            text: root.kicker
            color: Theme.muted
            font.family: Theme.fontBody
            font.pixelSize: 10
            font.weight: Font.ExtraBold
            textFormat: Text.PlainText
        }

        Text {
            width: parent.width
            text: root.title
            color: Theme.ink
            font.family: Theme.fontBody
            font.pixelSize: 14
            font.weight: Font.ExtraBold
        }

        Text {
            width: parent.width
            text: root.subtitle
            color: Theme.ink
            font.family: Theme.fontMono
            font.pixelSize: 21
            font.weight: Font.Bold
        }

        Text {
            width: parent.width
            text: root.limit
            color: Theme.muted
            font.family: Theme.fontBody
            font.pixelSize: 11
            font.weight: Font.DemiBold
        }
    }
}
