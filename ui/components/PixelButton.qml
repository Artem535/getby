import QtQuick
import QtQuick.Controls
import GetBy

Button {
    id: root

    property bool primary: false
    property int shadowDepth: 3

    implicitHeight: 40
    padding: 10
    font.family: Theme.fontDisplay
    font.pixelSize: 12
    font.weight: Font.Normal

    contentItem: Text {
        x: root.pressed ? root.shadowDepth : 0
        y: root.pressed ? root.shadowDepth : 0
        width: root.width - root.shadowDepth
        height: root.height - root.shadowDepth
        text: root.text
        font: root.font
        color: root.primary ? Theme.surface : Theme.ink
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }

    background: Item {
        Rectangle {
            x: root.shadowDepth
            y: root.shadowDepth
            width: parent.width - root.shadowDepth
            height: parent.height - root.shadowDepth
            color: root.primary ? Theme.accent : Theme.border
            radius: Theme.radius
        }

        Rectangle {
            id: face
            x: root.pressed ? root.shadowDepth : 0
            y: root.pressed ? root.shadowDepth : 0
            width: parent.width - root.shadowDepth
            height: parent.height - root.shadowDepth
            color: root.pressed
                   ? (root.primary ? Theme.border : Theme.background)
                   : (root.primary ? Theme.ink : Theme.surface)
            border.color: root.primary ? Theme.accent : Theme.border
            border.width: 2
            radius: Theme.radius

        }
    }
}
