import QtQuick
import GetBy

// Tappable object inside a room scene: press feedback only, no visible panel.
Item {
    id: root

    signal tapped()

    property string label: ""

    Accessible.role: Accessible.Button
    Accessible.name: root.label

    Rectangle {
        anchors.fill: parent
        color: mouse.pressed ? "#33FFF7E6" : "transparent"
        border.color: mouse.pressed ? Theme.ink : "transparent"
        border.width: 2
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        onClicked: root.tapped()
    }
}
