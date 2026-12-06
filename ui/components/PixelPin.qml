import QtQuick
import GetBy

// Cardboard pin for notes pinned to the corkboard. Position it from the
// call site: centered on the note's top edge, y: -6.
Item {
    id: root

    width: 10
    height: 10

    Rectangle {
        anchors.fill: parent
        color: Theme.ink
    }

    Rectangle {
        x: 3
        y: 3
        width: 4
        height: 4
        color: Theme.accent
    }
}
