import QtQuick
import GetBy

// Hard-edged pixel surface: solid face, ink border, opaque offset shadow.
// Content declared inside the panel is placed in the padded body.
Item {
    id: root

    default property alias content: body.data

    property color face: Theme.surface
    property color edge: Theme.ink
    property int depth: Theme.shadowDepth
    property bool pressed: false
    property bool highlight: true

    implicitWidth: 100
    implicitHeight: 100

    Rectangle {
        x: root.pressed ? 0 : root.depth
        y: root.pressed ? 0 : root.depth
        width: root.width - root.depth
        height: root.height - root.depth
        color: Theme.shadow
    }

    Rectangle {
        id: faceItem
        x: root.pressed ? root.depth : 0
        y: root.pressed ? root.depth : 0
        width: root.width - root.depth
        height: root.height - root.depth
        color: root.face
        border.color: root.edge
        border.width: Theme.borderWidth

        Rectangle {
            visible: root.highlight
            x: Theme.borderWidth + 1
            y: Theme.borderWidth + 1
            width: parent.width - 2 * (Theme.borderWidth + 1) - 1
            height: 1
            color: Theme.paperEdge
        }
    }

    Item {
        id: body
        x: faceItem.x + Theme.borderWidth
        y: faceItem.y + Theme.borderWidth
        width: faceItem.width - 2 * Theme.borderWidth
        height: faceItem.height - 2 * Theme.borderWidth
    }
}
