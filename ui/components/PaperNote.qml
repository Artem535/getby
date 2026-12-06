import QtQuick
import GetBy

Rectangle {
    id: root

    property string kicker: ""
    property string title: ""
    property string subtitle: ""
    property string limit: ""

    implicitWidth: 172
    implicitHeight: content.implicitHeight + 18
    color: Theme.surface
    border.color: Theme.border
    border.width: 2
    radius: Theme.radius

    Rectangle {
        width: 54
        height: 14
        x: (root.width - width) / 2
        y: -8
        color: Theme.surface
        border.color: Theme.muted
        border.width: 1
        opacity: 0.8
        rotation: -1
    }

    Column {
        id: content
        x: 9
        y: 9
        width: parent.width - 18
        spacing: 2

        Text {
            width: parent.width
            text: root.kicker
            color: Theme.border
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
            color: Theme.border
            font.family: Theme.fontBody
            font.pixelSize: 11
            font.weight: Font.DemiBold
        }
    }
}
