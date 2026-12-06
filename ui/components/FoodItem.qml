import QtQuick
import GetBy

// A product standing on a fridge shelf: sprite, name and expiry tag, no card.
Item {
    id: root

    property string name: ""
    property string iconName: "jar"
    property string freshness: "fresh"
    property string expiresIn: ""

    implicitHeight: 70

    Image {
        id: sprite
        x: 2
        width: 44
        height: 44
        anchors.verticalCenter: parent.verticalCenter
        source: "qrc:/qt/qml/GetBy/icons/" + root.iconName + ".svg"
        sourceSize: Qt.size(44, 44)
        smooth: false
    }

    Column {
        x: sprite.x + sprite.width + 8
        width: parent.width - x
        anchors.verticalCenter: parent.verticalCenter
        spacing: 5

        Text {
            width: parent.width
            text: root.name
            color: Theme.ink
            font.family: Theme.fontBody
            font.pixelSize: 14
            font.weight: Font.ExtraBold
            elide: Text.ElideRight
        }

        ExpiryChip {
            freshness: root.freshness
            expiresIn: root.expiresIn
            rotation: -1
        }
    }
}
