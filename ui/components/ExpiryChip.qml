import QtQuick
import GetBy

Rectangle {
    id: root

    property string freshness: "fresh"
    property string expiresIn: ""

    implicitWidth: label.implicitWidth + 16
    implicitHeight: 18
    color: Theme.surface
    border.width: 1
    border.color: freshness === "soon" ? Theme.accent
                 : freshness === "dead" ? Theme.ink
                 : Theme.border
    radius: Theme.radius

    Row {
        anchors.centerIn: parent
        spacing: 4

        Rectangle {
            width: 6
            height: 6
            color: root.freshness === "dead" ? Theme.ink
                 : root.freshness === "soon" ? Theme.accent
                 : Theme.teal
        }

        Text {
            id: label
            text: root.freshness === "dead"
                  ? "просрочено"
                  : (root.freshness === "soon" ? "скоро · " + root.expiresIn : "свежее · " + root.expiresIn)
            color: Theme.ink
            font.family: Theme.fontBody
            font.pixelSize: 10
            font.weight: Font.DemiBold
        }
    }
}
