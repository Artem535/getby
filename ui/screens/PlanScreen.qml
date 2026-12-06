import QtQuick
import GetBy

Item {
    id: root

    signal navigate(string target)

    property string mode: "normal"
    property bool alt: false
    property bool active: false

    Image {
        anchors.fill: parent
        source: "qrc:/qt/qml/GetBy/assets/balcony.png"
        fillMode: Image.PreserveAspectCrop
        smooth: false
        mipmap: false
        asynchronous: false
    }

    Rectangle {
        anchors.fill: parent
        color: Theme.ink
        opacity: 0.58
    }

    Rectangle {
        id: card
        x: 12
        y: root.active ? 48 : 86
        width: parent.width - 24
        height: cardColumn.height + 28
        opacity: root.active ? 1 : 0

        Behavior on y { NumberAnimation { duration: 240; easing.type: Easing.OutCubic } }
        Behavior on opacity { NumberAnimation { duration: 180; easing.type: Easing.OutCubic } }
        Behavior on height { NumberAnimation { duration: 180; easing.type: Easing.OutCubic } }
        color: Theme.surface
        border.color: Theme.border
        border.width: 3
        radius: Theme.radius

        Column {
            id: cardColumn
            x: 14
            y: 14
            width: parent.width - 28
            spacing: 10

            Row {
                width: parent.width
                spacing: 8

                Text {
                    text: "БАРСИК ПРЕДЛАГАЕТ"
                    color: Theme.border
                    font.family: Theme.fontBody
                    font.pixelSize: 10
                    font.weight: Font.ExtraBold
                }

                Item {
                    width: parent.width - 170
                    height: 1
                }

                PixelButton {
                    width: 32
                    height: 32
                    text: "×"
                    font.pixelSize: 16
                    onClicked: root.navigate("room")
                }
            }

            Text {
                width: parent.width
                text: root.mode === "lazy"
                      ? "Хлопья и сериал — тоже ужин."
                      : root.mode === "done"
                        ? "Готово. Барсик уже спит."
                        : root.alt ? "Сырники с вареньем" : "Паста с кабачком и сыром"
                color: Theme.ink
                font.family: Theme.fontBody
                font.pixelSize: 22
                font.weight: Font.ExtraBold
                wrapMode: Text.WordWrap
            }

            Text {
                width: parent.width
                visible: root.mode === "normal"
                text: root.alt
                      ? "Из холодильника: творог, яйца и ложка варенья. Кот проверил."
                      : "Из холодильника: кабачок, сыр и полпачки пасты. Кот проверил."
                color: Theme.ink
                font.family: Theme.fontBody
                font.pixelSize: 14
                font.weight: Font.DemiBold
                wrapMode: Text.WordWrap
            }

            Rectangle {
                width: parent.width
                height: buyColumn.height + 20
                visible: root.mode === "normal"
                color: Theme.background
                border.color: Theme.border
                border.width: 2
                radius: Theme.radius

                Column {
                    id: buyColumn
                    x: 10
                    y: 10
                    width: parent.width - 20
                    spacing: 2

                    Text {
                        text: "ДОКУПИТЬ"
                        color: Theme.border
                        font.family: Theme.fontBody
                        font.pixelSize: 10
                        font.weight: Font.ExtraBold
                    }

                    Text {
                        width: parent.width
                        text: "молоко 89 ₽ · хлеб 45 ₽"
                        color: Theme.ink
                        font.family: Theme.fontBody
                        font.pixelSize: 15
                        font.weight: Font.ExtraBold
                    }

                    Text {
                        width: parent.width
                        text: "134 ₽ из 640 — влезаем"
                        color: Theme.border
                        font.family: Theme.fontBody
                        font.pixelSize: 12
                        font.weight: Font.DemiBold
                    }
                }
            }

            Rectangle {
                width: parent.width
                height: funColumn.height + 20
                visible: root.mode === "normal"
                color: Theme.background
                border.color: Theme.border
                border.width: 2
                radius: Theme.radius

                Column {
                    id: funColumn
                    x: 10
                    y: 10
                    width: parent.width - 20
                    spacing: 2

                    Text {
                        text: "ВЕЧЕР"
                        color: Theme.border
                        font.family: Theme.fontBody
                        font.pixelSize: 10
                        font.weight: Font.ExtraBold
                    }

                    Text {
                        width: parent.width
                        text: "настолки с соседями"
                        color: Theme.ink
                        font.family: Theme.fontBody
                        font.pixelSize: 15
                        font.weight: Font.ExtraBold
                    }

                    Text {
                        width: parent.width
                        text: "0 ₽, если не проигрывать"
                        color: Theme.border
                        font.family: Theme.fontBody
                        font.pixelSize: 12
                        font.weight: Font.DemiBold
                    }
                }
            }

            Column {
                width: parent.width
                spacing: 8
                visible: root.mode === "normal"

                PixelButton {
                    width: parent.width
                    primary: true
                    text: "Готовим"
                    onClicked: root.mode = "cook"
                }

                Row {
                    width: parent.width
                    spacing: 8

                    PixelButton {
                        width: (parent.width - 8) / 2
                        text: "Другое"
                        onClicked: root.alt = !root.alt
                    }

                    PixelButton {
                        width: (parent.width - 8) / 2
                        text: "Лень"
                        onClicked: root.mode = "lazy"
                    }
                }
            }

            Column {
                width: parent.width
                spacing: 6
                visible: root.mode === "cook"

                Repeater {
                    model: [
                        "Поставить пасту — 12 минут",
                        "Обжарить кабачок и чеснок",
                        "Смешать с сыром, посолить",
                        "Позвать соседей, если они дома"
                    ]

                    Row {
                        width: parent.width
                        spacing: 8

                        Rectangle {
                            width: 20
                            height: 20
                            color: Theme.ink
                            radius: 1

                            Text {
                                anchors.centerIn: parent
                                text: index + 1
                                color: Theme.surface
                                font.family: Theme.fontMono
                                font.pixelSize: 11
                                font.weight: Font.Bold
                            }
                        }

                        Text {
                            width: parent.width - 28
                            text: modelData
                            color: Theme.ink
                            font.family: Theme.fontBody
                            font.pixelSize: 14
                            font.weight: Font.DemiBold
                            wrapMode: Text.WordWrap
                        }
                    }
                }

                Row {
                    width: parent.width
                    spacing: 8

                    PixelButton {
                        width: (parent.width - 8) / 2
                        primary: true
                        text: "Готово"
                        onClicked: root.mode = "done"
                    }

                    PixelButton {
                        width: (parent.width - 8) / 2
                        text: "Назад"
                        onClicked: root.mode = "normal"
                    }
                }
            }

            Rectangle {
                width: parent.width
                height: 78
                visible: root.mode === "lazy"
                color: Theme.background
                border.color: Theme.border
                border.width: 2
                radius: Theme.radius

                Text {
                    anchors.centerIn: parent
                    width: parent.width - 20
                    text: "Барсик свернулся клубком. Завтра начнём снова, без стыда."
                    color: Theme.ink
                    font.family: Theme.fontBody
                    font.pixelSize: 14
                    font.weight: Font.DemiBold
                    wrapMode: Text.WordWrap
                    horizontalAlignment: Text.AlignHCenter
                }
            }

            Row {
                width: parent.width
                spacing: 8
                visible: root.mode === "lazy"

                PixelButton {
                    width: (parent.width - 8) / 2
                    primary: true
                    text: "Всё-таки готовим"
                    onClicked: root.mode = "cook"
                }

                PixelButton {
                    width: (parent.width - 8) / 2
                    text: "В комнату"
                    onClicked: root.navigate("room")
                }
            }

            Rectangle {
                width: parent.width
                height: 78
                visible: root.mode === "done"
                color: Theme.background
                border.color: Theme.border
                border.width: 2
                radius: Theme.radius

                Text {
                    anchors.centerIn: parent
                    width: parent.width - 20
                    text: "Паста с кабачком · лимит цел, доставка не понадобилась."
                    color: Theme.ink
                    font.family: Theme.fontBody
                    font.pixelSize: 14
                    font.weight: Font.DemiBold
                    wrapMode: Text.WordWrap
                    horizontalAlignment: Text.AlignHCenter
                }
            }

            Row {
                width: parent.width
                spacing: 8
                visible: root.mode === "done"

                PixelButton {
                    width: (parent.width - 8) / 2
                    primary: true
                    text: "Ещё план"
                    onClicked: root.mode = "normal"
                }

                PixelButton {
                    width: (parent.width - 8) / 2
                    text: "В комнату"
                    onClicked: root.navigate("room")
                }
            }
        }
    }
}
