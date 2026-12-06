import QtQuick
import GetBy

// Title row of a detail sheet with a square close button.
Item {
    id: root

    property string title: ""

    signal closed()

    implicitHeight: 32

    Text {
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        text: root.title
        color: Theme.ink
        font.family: Theme.fontDisplay
        font.pixelSize: 18
    }

    PixelButton {
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        width: 32
        height: 32
        text: "×"
        font.pixelSize: 16
        onClicked: root.closed()
    }
}
