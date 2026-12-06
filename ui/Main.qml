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
    property string overlay: ""

    // Room cycle follows the prototype: swipe left goes to the next room,
    // swipe right to the previous one, and the chain wraps around.
    readonly property var roomOrder: ["room", "fridge", "board", "plan"]

    function stepRoom(direction) {
        const index = roomOrder.indexOf(screen)
        const next = (index + direction + roomOrder.length) % roomOrder.length
        screen = roomOrder[next]
    }

    function openOverlay(name) {
        overlay = name
    }

    function closeOverlay() {
        overlay = ""
    }

    FontLoader { id: displayFont; source: "qrc:/qt/qml/GetBy/fonts/ArkPixel.ttf" }
    FontLoader { id: bodyFont; source: "qrc:/qt/qml/GetBy/fonts/Nunito.ttf" }
    FontLoader { id: monoFont; source: "qrc:/qt/qml/GetBy/fonts/IBMPlexMono-Regular.ttf" }
    FontLoader { id: monoBoldFont; source: "qrc:/qt/qml/GetBy/fonts/IBMPlexMono-Bold.ttf" }

    // Swipe layer sits under the scenes, so hotspots and buttons keep
    // priority while any empty spot still switches rooms.
    MouseArea {
        anchors.fill: parent
        z: 0

        property real startX: 0
        property real startY: 0

        onPressed: (mouse) => {
            startX = mouse.x
            startY = mouse.y
        }

        onReleased: (mouse) => {
            const dx = mouse.x - startX
            const dy = mouse.y - startY
            if (Math.abs(dx) < 56 || Math.abs(dx) < Math.abs(dy) * 1.4)
                return
            app.stepRoom(dx < 0 ? 1 : -1)
        }
    }

    RoomScreen {
        anchors.fill: parent
        opacity: app.screen === "room" ? 1 : 0
        scale: app.screen === "room" ? 1 : 0.985
        enabled: app.screen === "room"
        z: app.screen === "room" ? 2 : 0
        onNavigate: (target) => app.screen = target
        onOpenOverlay: (name) => app.openOverlay(name)

        Behavior on opacity { NumberAnimation { duration: 220; easing.type: Easing.OutCubic } }
        Behavior on scale { NumberAnimation { duration: 260; easing.type: Easing.OutCubic } }
    }

    FridgeScreen {
        anchors.fill: parent
        opacity: app.screen === "fridge" ? 1 : 0
        scale: app.screen === "fridge" ? 1 : 0.985
        enabled: app.screen === "fridge"
        z: app.screen === "fridge" ? 2 : 0
        onNavigate: (target) => app.screen = target
        onOpenOverlay: (name) => app.openOverlay(name)

        Behavior on opacity { NumberAnimation { duration: 220; easing.type: Easing.OutCubic } }
        Behavior on scale { NumberAnimation { duration: 260; easing.type: Easing.OutCubic } }
    }

    BoardScreen {
        anchors.fill: parent
        opacity: app.screen === "board" ? 1 : 0
        scale: app.screen === "board" ? 1 : 0.985
        enabled: app.screen === "board"
        z: app.screen === "board" ? 2 : 0
        onNavigate: (target) => app.screen = target
        onOpenOverlay: (name) => app.openOverlay(name)

        Behavior on opacity { NumberAnimation { duration: 220; easing.type: Easing.OutCubic } }
        Behavior on scale { NumberAnimation { duration: 260; easing.type: Easing.OutCubic } }
    }

    PlanScreen {
        anchors.fill: parent
        opacity: app.screen === "plan" ? 1 : 0
        scale: app.screen === "plan" ? 1 : 0.985
        enabled: app.screen === "plan"
        z: app.screen === "plan" ? 2 : 0
        onNavigate: (target) => app.screen = target
        onOpenOverlay: (name) => app.openOverlay(name)

        Behavior on opacity { NumberAnimation { duration: 220; easing.type: Easing.OutCubic } }
        Behavior on scale { NumberAnimation { duration: 260; easing.type: Easing.OutCubic } }
    }

    FridgeOverlay {
        anchors.fill: parent
        z: 30
        visible: app.overlay === "fridge"
        active: visible
        onClosed: app.closeOverlay()

        Behavior on opacity { NumberAnimation { duration: 180; easing.type: Easing.OutCubic } }
    }

    BoardOverlay {
        anchors.fill: parent
        z: 30
        visible: app.overlay === "board"
        active: visible
        onClosed: app.closeOverlay()

        Behavior on opacity { NumberAnimation { duration: 180; easing.type: Easing.OutCubic } }
    }

    PlanOverlay {
        anchors.fill: parent
        z: 30
        visible: app.overlay === "plan"
        active: visible
        onClosed: app.closeOverlay()

        Behavior on opacity { NumberAnimation { duration: 180; easing.type: Easing.OutCubic } }
    }
}
