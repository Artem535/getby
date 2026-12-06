import QtQuick
import GetBy

// Room title board: a paper strip with square nav buttons, so the title never
// sits directly on the room artwork.
Item {
    id: root

    property string title: ""
    property string subtitle: ""

    signal back()
    signal forward()

    implicitHeight: 64

    PixelPanel {
        id: bar
        anchors.fill: parent
        anchors.leftMargin: 12
        anchors.rightMargin: 12
        anchors.bottomMargin: Theme.shadowDepth

        PixelButton {
            id: backButton
            x: 6
            y: 6
            width: 40
            height: 40
            text: "←"
            font.pixelSize: 16
            onClicked: root.back()
        }

        PixelButton {
            id: forwardButton
            y: 6
            width: 40
            height: 40
            anchors.right: parent.right
            anchors.rightMargin: 6
            text: "→"
            font.pixelSize: 16
            onClicked: root.forward()
        }

        Column {
            x: backButton.x + backButton.width + 8
            y: 9
            width: bar.width - 108
            spacing: 1

            Text {
                width: parent.width
                text: root.title
                color: Theme.ink
                font.family: Theme.fontDisplay
                font.pixelSize: 20
                font.weight: Font.Normal
                elide: Text.ElideRight
            }

            Text {
                width: parent.width
                text: root.subtitle
                color: Theme.muted
                font.family: Theme.fontBody
                font.pixelSize: 11
                font.weight: Font.DemiBold
                elide: Text.ElideRight
            }
        }
    }
}
