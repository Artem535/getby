import QtQuick
import GetBy

// Balcony scene: the cat on the rug opens the dinner plan.
Item {
    id: root

    signal navigate(string target)
    signal openOverlay(string name)

    Image {
        anchors.fill: parent
        source: "qrc:/qt/qml/GetBy/assets/balcony.png"
        fillMode: Image.PreserveAspectCrop
        smooth: false
        mipmap: false
        asynchronous: false
    }

    Hotspot {
        x: 48
        y: 520
        width: 180
        height: 182
        label: "Барсик"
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
            { label: "План", action: "plan" },
            { label: "В комнату", action: "room" }
        ]
        onTriggered: (action) => {
            if (action === "room")
                root.navigate("room")
            else
                root.openOverlay(action)
        }
    }
}
