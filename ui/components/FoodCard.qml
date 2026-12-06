import QtQuick
import GetBy

Rectangle {
    id: root

    property string name: ""
    property string iconName: "jar"
    property string freshness: "fresh"
    property string expiresIn: ""

    implicitHeight: 76
    color: Theme.surface
    border.color: Theme.border
    border.width: 2
    radius: Theme.radius

    Row {
        anchors.fill: parent
        anchors.margins: 8
        spacing: 8

        Image {
            width: 38
            height: 38
            source: "qrc:/qt/qml/GetBy/icons/" + root.iconName + ".svg"
            sourceSize: Qt.size(38, 38)
            smooth: false
            anchors.verticalCenter: parent.verticalCenter
        }

        Column {
            width: parent.width - 46
            spacing: 5
            anchors.verticalCenter: parent.verticalCenter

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
            }
        }
    }
}
