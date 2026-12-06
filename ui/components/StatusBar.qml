import QtQuick
import GetBy

Item {
    id: root

    height: Theme.safeTop

    Text {
        x: 19
        y: 14
        text: "9:41"
        color: Theme.ink
        font.family: Theme.fontBody
        font.pixelSize: 14
        font.weight: Font.Bold
    }

    Row {
        anchors.right: parent.right
        anchors.rightMargin: 19
        anchors.top: parent.top
        anchors.topMargin: 16
        spacing: 5

        Rectangle { width: 15; height: 2; color: Theme.ink }
        Rectangle { width: 3; height: 6; color: Theme.ink }
        Rectangle { width: 3; height: 9; color: Theme.ink }
        Rectangle { width: 3; height: 12; color: Theme.ink }
        Rectangle { width: 9; height: 14; radius: 2; color: Theme.ink }
    }
}
