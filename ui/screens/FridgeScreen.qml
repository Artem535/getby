import QtQuick
import GetBy

// Kitchen scene: the fridge door and the table are the tappable objects.
Item {
    id: root

    signal navigate(string target)
    signal openOverlay(string name)

    Image {
        anchors.fill: parent
        source: "qrc:/qt/qml/GetBy/assets/kitchen.png"
        fillMode: Image.PreserveAspectCrop
        smooth: false
        mipmap: false
        asynchronous: false
    }

    Hotspot {
        x: 0
        y: 396
        width: 76
        height: 152
        label: "холодильник"
        onTapped: root.openOverlay("fridge")
    }

    Hotspot {
        x: 116
        y: 466
        width: 110
        height: 60
        label: "что приготовить?"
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
            { label: "Холодильник", action: "fridge" },
            { label: "Что приготовить?", action: "plan" }
        ]
        onTriggered: (action) => root.openOverlay(action)
    }
}
