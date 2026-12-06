import QtQuick
import GetBy

// Study scene: a small corkboard on the wall opens the full board.
Item {
    id: root

    signal navigate(string target)
    signal openOverlay(string name)

    Image {
        anchors.fill: parent
        source: "qrc:/qt/qml/GetBy/assets/study.png"
        fillMode: Image.PreserveAspectCrop
        smooth: false
        mipmap: false
        asynchronous: false
    }

    PixelPanel {
        x: 150
        y: 178
        width: 168
        height: 132
        face: Theme.cork
        depth: 3
        highlight: false

        Row {
            x: 10
            y: 12
            width: parent.width - 20
            spacing: 6

            PixelPanel {
                width: (parent.width - 6) / 2
                height: 54
                depth: 2
                rotation: -3

                PixelPin {
                    x: (parent.width - width) / 2
                    y: -5
                }

                Column {
                    anchors.centerIn: parent
                    spacing: 1

                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "640 ₽"
                        color: Theme.ink
                        font.family: Theme.fontMono
                        font.pixelSize: 12
                        font.weight: Font.Bold
                    }

                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "сегодня"
                        color: Theme.muted
                        font.family: Theme.fontBody
                        font.pixelSize: 9
                        font.weight: Font.Bold
                    }
                }
            }

            PixelPanel {
                width: (parent.width - 6) / 2
                height: 54
                depth: 2
                rotation: 4

                PixelPin {
                    x: (parent.width - width) / 2
                    y: -5
                }

                Column {
                    anchors.centerIn: parent
                    spacing: 1

                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "4 500 ₽"
                        color: Theme.ink
                        font.family: Theme.fontMono
                        font.pixelSize: 12
                        font.weight: Font.Bold
                    }

                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "осталось"
                        color: Theme.muted
                        font.family: Theme.fontBody
                        font.pixelSize: 9
                        font.weight: Font.Bold
                    }
                }
            }
        }
    }

    Hotspot {
        x: 150
        y: 178
        width: 168
        height: 132
        label: "доска"
        onTapped: root.openOverlay("board")
    }

    Hotspot {
        x: 222
        y: 392
        width: 40
        height: 46
        label: "лампа"
        onTapped: root.openOverlay("plan")
    }

    QuickBar {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.leftMargin: 12
        anchors.rightMargin: 12
        anchors.bottomMargin: 12
        actions: [
            { label: "Доска", action: "board" },
            { label: "План", action: "plan" }
        ]
        onTriggered: (action) => root.openOverlay(action)
    }
}
