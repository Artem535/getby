import QtQuick
import GetBy

// Living room scene: taped note and the cat are the tappable objects.
Item {
    id: root

    signal navigate(string target)
    signal openOverlay(string name)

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
        y: 14
        width: 172
        kicker: "до зарплаты"
        title: "7 дней"
        subtitle: "4 500 ₽"
        limit: "≈ 640 ₽ в день"
    }

    Hotspot {
        x: 16
        y: 14
        width: 172
        height: 90
        label: "бюджет"
        onTapped: root.openOverlay("board")
    }

    Item {
        id: catHotspot
        x: 200
        y: 498
        width: 150
        height: 92

        Hotspot {
            anchors.fill: parent
            label: "Барсик"
            onTapped: root.openOverlay("plan")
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
            border.color: Theme.ink
            border.width: 2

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

    QuickBar {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.leftMargin: 12
        anchors.rightMargin: 12
        anchors.bottomMargin: 12
        actions: [
            { label: "Холодильник", action: "fridge" },
            { label: "Доска", action: "board" },
            { label: "План", action: "plan" }
        ]
        onTriggered: (action) => root.openOverlay(action)
    }
}
