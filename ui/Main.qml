import QtQuick
import QtQuick.Controls
import GetBy

ApplicationWindow {
    id: app

    width: Theme.frameWidth
    height: Theme.frameHeight
    minimumWidth: Theme.frameWidth
    maximumWidth: Theme.frameWidth
    minimumHeight: Theme.frameHeight
    maximumHeight: Theme.frameHeight
    visible: true
    title: "Доживём"
    color: Theme.ink

    property string screen: "room"

    FontLoader { id: displayFont; source: "qrc:/qt/qml/GetBy/fonts/ArkPixel.ttf" }
    FontLoader { id: bodyFont; source: "qrc:/qt/qml/GetBy/fonts/Nunito.ttf" }
    FontLoader { id: monoFont; source: "qrc:/qt/qml/GetBy/fonts/IBMPlexMono-Regular.ttf" }
    FontLoader { id: monoBoldFont; source: "qrc:/qt/qml/GetBy/fonts/IBMPlexMono-Bold.ttf" }

    RoomScreen {
        anchors.fill: parent
        opacity: app.screen === "room" ? 1 : 0
        scale: app.screen === "room" ? 1 : 0.985
        enabled: app.screen === "room"
        z: app.screen === "room" ? 2 : 0
        onNavigate: app.screen = target

        Behavior on opacity { NumberAnimation { duration: 220; easing.type: Easing.OutCubic } }
        Behavior on scale { NumberAnimation { duration: 260; easing.type: Easing.OutCubic } }
    }

    FridgeScreen {
        anchors.fill: parent
        opacity: app.screen === "fridge" ? 1 : 0
        scale: app.screen === "fridge" ? 1 : 0.985
        enabled: app.screen === "fridge"
        z: app.screen === "fridge" ? 2 : 0
        onNavigate: app.screen = target

        Behavior on opacity { NumberAnimation { duration: 220; easing.type: Easing.OutCubic } }
        Behavior on scale { NumberAnimation { duration: 260; easing.type: Easing.OutCubic } }
    }

    BoardScreen {
        anchors.fill: parent
        opacity: app.screen === "board" ? 1 : 0
        scale: app.screen === "board" ? 1 : 0.985
        enabled: app.screen === "board"
        z: app.screen === "board" ? 2 : 0
        active: app.screen === "board"
        onNavigate: app.screen = target

        Behavior on opacity { NumberAnimation { duration: 220; easing.type: Easing.OutCubic } }
        Behavior on scale { NumberAnimation { duration: 260; easing.type: Easing.OutCubic } }
    }

    PlanScreen {
        anchors.fill: parent
        opacity: app.screen === "plan" ? 1 : 0
        scale: app.screen === "plan" ? 1 : 0.985
        enabled: app.screen === "plan"
        z: app.screen === "plan" ? 2 : 0
        active: app.screen === "plan"
        onNavigate: app.screen = target

        Behavior on opacity { NumberAnimation { duration: 220; easing.type: Easing.OutCubic } }
        Behavior on scale { NumberAnimation { duration: 260; easing.type: Easing.OutCubic } }
    }

    StatusBar {
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        z: 20
    }

    Rectangle {
        width: 14
        height: 14
        radius: 7
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        anchors.topMargin: 14
        color: Theme.ink
        border.color: Theme.border
        border.width: 3
        z: 21
    }
}
