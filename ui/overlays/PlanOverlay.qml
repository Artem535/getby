import QtQuick
import GetBy

// Cat's dinner plan, opened from a cat hotspot or a quick button.
Item {
    id: root

    signal closed()

    property bool active: false
    property string mode: "normal"
    property bool alt: false

    Rectangle {
        anchors.fill: parent
        color: Theme.ink
        opacity: 0.55

        MouseArea {
            anchors.fill: parent
            onClicked: root.closed()
        }
    }

    PixelPanel {
        id: sheet
        x: 12
        width: parent.width - 24
        y: 62
        height: sheetColumn.height + 28
        depth: 4

        Rectangle {
            x: (parent.width - width) / 2
            y: -2
            width: 46
            height: 14
            color: Theme.paperEdge
            border.color: Theme.ink
            border.width: 2

            Rectangle {
                x: 6
                y: 3
                width: parent.width - 12
                height: 2
                color: Theme.muted
            }
        }

        Column {
            id: sheetColumn
            x: 10
            y: 10
            width: parent.width - 20
            spacing: 8

            Row {
                width: parent.width
                spacing: 8

                Text {
                    text: "БАРСИК ПРЕДЛАГАЕТ"
                    color: Theme.muted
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
                    onClicked: root.closed()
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
                font.pixelSize: 20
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
                font.pixelSize: 13
                font.weight: Font.DemiBold
                wrapMode: Text.WordWrap
            }

            Rectangle {
                width: parent.width
                height: buyColumn.height + 18
                visible: root.mode === "normal"
                color: Theme.background
                border.color: Theme.border
                border.width: 2

                Column {
                    id: buyColumn
                    x: 9
                    y: 9
                    width: parent.width - 18
                    spacing: 1

                    Text {
                        text: "ДОКУПИТЬ"
                        color: Theme.muted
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
                        color: Theme.muted
                        font.family: Theme.fontBody
                        font.pixelSize: 12
                        font.weight: Font.DemiBold
                    }
                }
            }

            Rectangle {
                width: parent.width
                height: funColumn.height + 18
                visible: root.mode === "normal"
                color: Theme.background
                border.color: Theme.border
                border.width: 2

                Column {
                    id: funColumn
                    x: 9
                    y: 9
                    width: parent.width - 18
                    spacing: 1

                    Text {
                        text: "ВЕЧЕР"
                        color: Theme.muted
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
                        color: Theme.muted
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
                    onClicked: root.closed()
                }
            }

            Rectangle {
                width: parent.width
                height: 78
                visible: root.mode === "done"
                color: Theme.background
                border.color: Theme.border
                border.width: 2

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
                    onClicked: root.closed()
                }
            }
        }
    }
}
