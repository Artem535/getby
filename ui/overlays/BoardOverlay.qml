import QtQuick
import GetBy

// Weekly board opened from the study corkboard or from a quick button.
Item {
    id: root

    signal closed()

    property bool active: false
    property real barsProgress: 0

    onActiveChanged: if (active) barsAnim.restart()

    NumberAnimation {
        id: barsAnim
        target: root
        property: "barsProgress"
        from: 0
        to: 1
        duration: 550
        easing.type: Easing.OutCubic
    }

    ListModel {
        id: shopModel

        ListElement { name: "Молоко"; price: "89 ₽"; bought: false }
        ListElement { name: "Яйца"; price: "129 ₽"; bought: false }
        ListElement { name: "Сыр"; price: "240 ₽"; bought: false }
        ListElement { name: "Хлеб"; price: "45 ₽"; bought: false }
        ListElement { name: "Масло"; price: "180 ₽"; bought: false }
        ListElement { name: "Йогурт"; price: "69 ₽"; bought: false }
    }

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
        anchors.fill: parent
        anchors.leftMargin: 12
        anchors.rightMargin: 12
        anchors.topMargin: 62
        anchors.bottomMargin: 12
        depth: 4

        Column {
            x: 10
            y: 10
            width: parent.width - 20
            height: parent.height - 20
            spacing: 10

            SheetHeader {
                width: parent.width
                title: "ДОСКА"
                onClosed: root.closed()
            }

            Flickable {
                id: boardFlick
                width: parent.width
                height: parent.height - 42
                contentWidth: width
                contentHeight: cork.height
                clip: true
                boundsBehavior: Flickable.StopAtBounds

                PixelPanel {
                    id: cork
                    width: parent.width
                    height: notes.height + 24
                    face: Theme.cork
                    depth: 4
                    highlight: false

                    Column {
                        id: notes
                        x: 12
                        y: 12
                        width: parent.width - 24
                        spacing: 10

                        Row {
                            width: parent.width
                            spacing: 10

                            PixelPanel {
                                width: (parent.width - 10) / 2
                                height: 78
                                depth: 2
                                rotation: -0.6

                                PixelPin {
                                    x: (parent.width - width) / 2
                                    y: -6
                                }

                                Column {
                                    x: 9
                                    y: 9
                                    width: parent.width - 18
                                    spacing: 1

                                    Text {
                                        text: "СЕГОДНЯ"
                                        color: Theme.muted
                                        font.family: Theme.fontBody
                                        font.pixelSize: 10
                                        font.weight: Font.ExtraBold
                                    }

                                    Text {
                                        text: "640 ₽"
                                        color: Theme.ink
                                        font.family: Theme.fontMono
                                        font.pixelSize: 21
                                        font.weight: Font.Bold
                                    }

                                    Text {
                                        text: "лимит на день"
                                        color: Theme.muted
                                        font.family: Theme.fontBody
                                        font.pixelSize: 11
                                        font.weight: Font.DemiBold
                                    }
                                }
                            }

                            PixelPanel {
                                width: (parent.width - 10) / 2
                                height: 78
                                depth: 2
                                rotation: 0.5

                                PixelPin {
                                    x: (parent.width - width) / 2
                                    y: -6
                                }

                                Column {
                                    x: 9
                                    y: 9
                                    width: parent.width - 18
                                    spacing: 1

                                    Text {
                                        text: "ОСТАЛОСЬ"
                                        color: Theme.muted
                                        font.family: Theme.fontBody
                                        font.pixelSize: 10
                                        font.weight: Font.ExtraBold
                                    }

                                    Text {
                                        text: "4 500 ₽"
                                        color: Theme.ink
                                        font.family: Theme.fontMono
                                        font.pixelSize: 21
                                        font.weight: Font.Bold
                                    }

                                    Text {
                                        text: "до зарплаты 7 дней"
                                        color: Theme.muted
                                        font.family: Theme.fontBody
                                        font.pixelSize: 11
                                        font.weight: Font.DemiBold
                                    }
                                }
                            }
                        }

                        PixelPanel {
                            width: parent.width
                            height: spendContent.height + 20
                            depth: 2
                            rotation: 0.3

                            PixelPin {
                                x: (parent.width - width) / 2
                                y: -6
                            }

                            Column {
                                id: spendContent
                                x: 10
                                y: 10
                                width: parent.width - 20
                                spacing: 7

                                Row {
                                    width: parent.width

                                    Text {
                                        text: "КУДА УХОДИТ"
                                        color: Theme.muted
                                        font.family: Theme.fontBody
                                        font.pixelSize: 10
                                        font.weight: Font.ExtraBold
                                    }

                                    Item { width: parent.width - 110; height: 1 }

                                    Text {
                                        text: "неделя"
                                        color: Theme.muted
                                        font.family: Theme.fontBody
                                        font.pixelSize: 10
                                        font.weight: Font.DemiBold
                                    }
                                }

                                Repeater {
                                    model: [
                                        { label: "Еда", share: 1.0, sum: "1 240 ₽" },
                                        { label: "Дом", share: 0.62, sum: "760 ₽" },
                                        { label: "Кот", share: 0.39, sum: "480 ₽" }
                                    ]

                                    Row {
                                        width: parent.width
                                        spacing: 6

                                        Text {
                                            width: 40
                                            text: modelData.label
                                            color: Theme.ink
                                            font.family: Theme.fontBody
                                            font.pixelSize: 12
                                            font.weight: Font.Bold
                                        }

                                        Item {
                                            width: parent.width - 40 - 64 - 12
                                            height: 12

                                            Rectangle {
                                                width: parent.width * modelData.share
                                                height: 12
                                                color: Theme.teal
                                            }
                                        }

                                        Text {
                                            width: 64
                                            text: modelData.sum
                                            horizontalAlignment: Text.AlignRight
                                            color: Theme.ink
                                            font.family: Theme.fontMono
                                            font.pixelSize: 11
                                        }
                                    }
                                }
                            }
                        }

                        PixelPanel {
                            width: parent.width
                            height: chartContent.height + 20
                            depth: 2
                            rotation: -0.4

                            PixelPin {
                                x: (parent.width - width) / 2
                                y: -6
                            }

                            Column {
                                id: chartContent
                                x: 10
                                y: 10
                                width: parent.width - 20
                                spacing: 6

                                Row {
                                    width: parent.width

                                    Text {
                                        text: "ТРАТЫ ЗА НЕДЕЛЮ"
                                        color: Theme.muted
                                        font.family: Theme.fontBody
                                        font.pixelSize: 10
                                        font.weight: Font.ExtraBold
                                    }

                                    Item { width: parent.width - 190; height: 1 }

                                    Text {
                                        text: "сегодня 410 ₽"
                                        color: Theme.accent
                                        font.family: Theme.fontBody
                                        font.pixelSize: 10
                                        font.weight: Font.Bold
                                    }
                                }

                                Row {
                                    width: parent.width
                                    height: 64
                                    spacing: 5

                                    Repeater {
                                        model: [28, 42, 24, 60, 40, 52, 31]

                                        Item {
                                            width: (parent.width - 6 * 5) / 7
                                            height: 64

                                            Rectangle {
                                                anchors.bottom: parent.bottom
                                                width: parent.width
                                                height: modelData * root.barsProgress
                                                color: index === 6 ? Theme.accent : Theme.teal
                                            }
                                        }
                                    }
                                }

                                Row {
                                    width: parent.width
                                    spacing: 5

                                    Repeater {
                                        model: ["Пн", "Вт", "Ср", "Чт", "Пт", "Сб", "Вс"]

                                        Text {
                                            width: (parent.width - 6 * 5) / 7
                                            text: modelData
                                            horizontalAlignment: Text.AlignHCenter
                                            color: Theme.muted
                                            font.family: Theme.fontBody
                                            font.pixelSize: 10
                                        }
                                    }
                                }
                            }
                        }

                        PixelPanel {
                            width: parent.width
                            height: shopContent.height + 20
                            depth: 2
                            rotation: 0.4

                            PixelPin {
                                x: (parent.width - width) / 2
                                y: -6
                            }

                            Column {
                                id: shopContent
                                x: 10
                                y: 10
                                width: parent.width - 20
                                spacing: 6

                                Row {
                                    width: parent.width

                                    Text {
                                        text: "В МАГАЗИН"
                                        color: Theme.muted
                                        font.family: Theme.fontBody
                                        font.pixelSize: 10
                                        font.weight: Font.ExtraBold
                                    }

                                    Item { width: parent.width - 120; height: 1 }

                                    Text {
                                        text: "6 позиций"
                                        color: Theme.muted
                                        font.family: Theme.fontBody
                                        font.pixelSize: 10
                                        font.weight: Font.DemiBold
                                    }
                                }

                                Repeater {
                                    model: shopModel

                                    Item {
                                        width: shopContent.width
                                        height: 28

                                        Row {
                                            anchors.fill: parent
                                            spacing: 8

                                            Rectangle {
                                                width: 18
                                                height: 18
                                                anchors.verticalCenter: parent.verticalCenter
                                                color: model.bought ? Theme.teal : Theme.surface
                                                border.color: Theme.ink
                                                border.width: 2

                                                Text {
                                                    anchors.centerIn: parent
                                                    visible: model.bought
                                                    text: "✓"
                                                    color: Theme.surface
                                                    font.family: Theme.fontBody
                                                    font.pixelSize: 12
                                                    font.weight: Font.Bold
                                                }
                                            }

                                            Text {
                                                width: parent.width - 18 - 64 - 16
                                                anchors.verticalCenter: parent.verticalCenter
                                                text: model.name
                                                color: Theme.ink
                                                font.family: Theme.fontBody
                                                font.pixelSize: 13
                                                font.weight: Font.DemiBold
                                                font.strikeout: model.bought
                                                elide: Text.ElideRight
                                            }

                                            Text {
                                                width: 64
                                                anchors.verticalCenter: parent.verticalCenter
                                                horizontalAlignment: Text.AlignRight
                                                text: model.price
                                                color: Theme.ink
                                                font.family: Theme.fontMono
                                                font.pixelSize: 11
                                            }
                                        }

                                        MouseArea {
                                            anchors.fill: parent
                                            onClicked: shopModel.setProperty(index, "bought", !model.bought)
                                        }
                                    }
                                }

                                Text {
                                    width: parent.width
                                    text: "К покупке — 752 ₽"
                                    color: Theme.muted
                                    font.family: Theme.fontBody
                                    font.pixelSize: 11
                                    font.weight: Font.Bold
                                }
                            }
                        }

                        PixelPanel {
                            width: parent.width
                            height: 62
                            depth: 2
                            face: Theme.surface
                            rotation: -0.5

                            PixelPin {
                                x: (parent.width - width) / 2
                                y: -6
                            }

                            Column {
                                x: 10
                                y: 8
                                width: parent.width - 20
                                spacing: 2

                                Text {
                                    text: "ЦЕЛЬ НЕДЕЛИ"
                                    color: Theme.muted
                                    font.family: Theme.fontBody
                                    font.pixelSize: 10
                                    font.weight: Font.ExtraBold
                                }

                                Text {
                                    width: parent.width
                                    text: "отложить 1 500 ₽ на тёплый плед"
                                    color: Theme.ink
                                    font.family: Theme.fontBody
                                    font.pixelSize: 14
                                    font.weight: Font.ExtraBold
                                    elide: Text.ElideRight
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
