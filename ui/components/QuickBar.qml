import QtQuick
import GetBy

// Bottom shortcut strip of a room scene.
PixelPanel {
    id: root

    property var actions: []

    signal triggered(string action)

    implicitHeight: 60

    Row {
        anchors.fill: parent
        anchors.margins: 8
        spacing: 8

        Repeater {
            model: root.actions

            delegate: PixelButton {
                width: (parent.width - (root.actions.length - 1) * 8) / root.actions.length
                height: parent.height
                text: modelData.label
                onClicked: root.triggered(modelData.action)
            }
        }
    }
}
