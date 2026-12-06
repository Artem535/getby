import QtQuick
import GetBy

Item {
    id: root

    property string title: ""
    property string subtitle: ""

    signal back()
    signal forward()

    implicitHeight: 62

    Row {
        anchors.fill: parent
        anchors.leftMargin: 12
        anchors.rightMargin: 12
        spacing: 10

        PixelButton {
            width: 40
            height: 40
            text: "←"
            font.pixelSize: 16
            anchors.verticalCenter: parent.verticalCenter
            onClicked: root.back()
        }

        Column {
            width: parent.width - 44 * 2 - 20
            spacing: 2
            anchors.verticalCenter: parent.verticalCenter

            Text {
                width: parent.width
                text: root.title
                color: Theme.ink
                font.family: Theme.fontDisplay
                font.pixelSize: 24
                font.weight: Font.Normal
                elide: Text.ElideRight
            }

            Text {
                width: parent.width
                text: root.subtitle
                color: Theme.border
                font.family: Theme.fontBody
                font.pixelSize: 12
                font.weight: Font.DemiBold
                elide: Text.ElideRight
            }
        }

        PixelButton {
            width: 40
            height: 40
            text: "→"
            font.pixelSize: 16
            anchors.verticalCenter: parent.verticalCenter
            onClicked: root.forward()
        }
    }
}
