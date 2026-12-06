import QtQuick
import GetBy

Item {
    id: root

    signal navigate(string target)

    Image {
        anchors.fill: parent
        source: "qrc:/qt/qml/GetBy/assets/room.png"
        fillMode: Image.PreserveAspectCrop
        smooth: false
        mipmap: false
        asynchronous: false
    }

    PaperNote {
        x: 16
        y: 54
        width: 172
        kicker: "до зарплаты"
        title: "7 дней"
        subtitle: "4 500 ₽"
        limit: "≈ 640 ₽ в день"
    }

    Row {
        width: 238
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 14
        spacing: 8

        PixelButton {
            width: 116
            text: "← холодильник"
            onClicked: root.navigate("fridge")
        }

        PixelButton {
            width: 114
            text: "доска →"
            onClicked: root.navigate("board")
        }
    }

    Item {
        id: catHotspot
        x: 200
        y: 500
        width: 150
        height: 90

        MouseArea {
            anchors.fill: parent
            onClicked: root.navigate("plan")
        }

        Text {
            text: "z"
            x: 86
            y: -6
            color: Theme.muted
            font.family: Theme.fontDisplay
            font.pixelSize: 14
            opacity: 0.5

            SequentialAnimation on y {
                running: true
                loops: Animation.Infinite
                NumberAnimation { from: -6; to: -20; duration: 1800; easing.type: Easing.InOutSine }
                NumberAnimation { from: -20; to: -6; duration: 1800; easing.type: Easing.InOutSine }
            }

            SequentialAnimation on opacity {
                running: true
                loops: Animation.Infinite
                NumberAnimation { from: 0.15; to: 0.65; duration: 1800; easing.type: Easing.InOutSine }
                NumberAnimation { from: 0.65; to: 0.15; duration: 1800; easing.type: Easing.InOutSine }
            }
        }

        Rectangle {
            id: catBubble
            x: 0
            y: -28
            width: 64
            height: 28
            color: Theme.surface
            border.color: Theme.border
            border.width: 2
            radius: Theme.radius

            Text {
                anchors.centerIn: parent
                text: "план?"
                color: Theme.ink
                font.family: Theme.fontBody
                font.pixelSize: 12
                font.weight: Font.ExtraBold
            }

            SequentialAnimation on y {
                running: true
                loops: Animation.Infinite
                NumberAnimation { from: -28; to: -34; duration: 1600; easing.type: Easing.InOutSine }
                NumberAnimation { from: -34; to: -28; duration: 1600; easing.type: Easing.InOutSine }
            }
        }
    }
}
