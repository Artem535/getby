import QtQuick
import QtQuick.Controls
import GetBy

Item {
    id: root

    signal navigate(string target)

    property bool addOpen: false
    property bool scanOpen: false

    ListModel {
        id: fridgeModel

        ListElement { name: "Молоко"; iconName: "milk"; state: "soon"; left: "2 дн." }
        ListElement { name: "Яйца"; iconName: "egg"; state: "fresh"; left: "5 дн." }
        ListElement { name: "Сыр"; iconName: "cheese"; state: "soon"; left: "3 дн." }
        ListElement { name: "Кабачок"; iconName: "zucchini"; state: "fresh"; left: "6 дн." }
        ListElement { name: "Морковь"; iconName: "carrot"; state: "dead"; left: "" }
        ListElement { name: "Хлеб"; iconName: "bread"; state: "fresh"; left: "4 дн." }
        ListElement { name: "Масло"; iconName: "butter"; state: "fresh"; left: "10 дн." }
        ListElement { name: "Йогурт"; iconName: "yogurt"; state: "soon"; left: "1 дн." }
        ListElement { name: "Помидоры"; iconName: "tomato"; state: "fresh"; left: "4 дн." }
        ListElement { name: "Сметана"; iconName: "cream"; state: "soon"; left: "2 дн." }
        ListElement { name: "Кефир"; iconName: "milk"; state: "fresh"; left: "3 дн." }
        ListElement { name: "Огурцы"; iconName: "zucchini"; state: "fresh"; left: "7 дн." }
    }

    Image {
        anchors.fill: parent
        source: "qrc:/qt/qml/GetBy/assets/kitchen.png"
        fillMode: Image.PreserveAspectCrop
        smooth: false
        mipmap: false
        asynchronous: false
    }

    Item {
        anchors.fill: parent
        anchors.topMargin: Theme.safeTop
        anchors.bottomMargin: Theme.safeBottom

        ScreenHeader {
            id: header
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            title: "ХОЛОДИЛЬНИК"
            subtitle: "сроки, не чувства"
            onBack: root.navigate("room")
            onForward: root.navigate("board")
        }

        Column {
            id: actions
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.leftMargin: 12
            anchors.rightMargin: 12
            anchors.bottom: parent.bottom
            spacing: 8

            PixelButton {
                width: parent.width
                height: 40
                primary: true
                text: "Что приготовить?"
                onClicked: root.navigate("plan")
            }

            Row {
                width: parent.width
                spacing: 8

                PixelButton {
                    width: (parent.width - 8) / 2
                    text: "Сканер"
                    onClicked: root.scanOpen = true
                }

                PixelButton {
                    width: (parent.width - 8) / 2
                    text: "Добавить"
                    onClicked: root.addOpen = true
                }
            }
        }

        // The open fridge: white cabinet, cold interior, glass shelves.
        PixelPanel {
            id: cabinet
            x: 12
            width: parent.width - 24
            y: header.height + 6
            height: actions.y - y - 8
            face: Theme.fridgeBody

            Rectangle {
                anchors.fill: parent
                anchors.margins: 2
                color: Theme.cold
                border.color: Theme.coldEdge
                border.width: 2
            }

            Flickable {
                id: shelves
                anchors.fill: parent
                anchors.leftMargin: 9
                anchors.topMargin: 9
                anchors.bottomMargin: 9
                anchors.rightMargin: 24
                contentWidth: width
                contentHeight: shelfColumn.height
                clip: true
                boundsBehavior: Flickable.StopAtBounds

                Column {
                    id: shelfColumn
                    width: shelves.width

                    Repeater {
                        model: Math.ceil(fridgeModel.count / 2)

                        delegate: Item {
                            id: shelfRow
                            width: shelfColumn.width
                            height: 88

                            property bool hasRight: index * 2 + 1 < fridgeModel.count
                            property var leftItem: fridgeModel.get(index * 2)
                            property var rightItem: hasRight
                                                     ? fridgeModel.get(index * 2 + 1)
                                                     : null

                            Row {
                                x: 2
                                y: 2
                                width: parent.width - 4
                                spacing: 10

                                FoodItem {
                                    width: (parent.width - 10) / 2
                                    name: shelfRow.leftItem ? shelfRow.leftItem.name : ""
                                    iconName: shelfRow.leftItem ? shelfRow.leftItem.iconName : "jar"
                                    freshness: shelfRow.leftItem ? shelfRow.leftItem.state : "fresh"
                                    expiresIn: shelfRow.leftItem ? shelfRow.leftItem.left : ""
                                }

                                FoodItem {
                                    width: (parent.width - 10) / 2
                                    visible: shelfRow.hasRight
                                    name: shelfRow.rightItem ? shelfRow.rightItem.name : ""
                                    iconName: shelfRow.rightItem ? shelfRow.rightItem.iconName : "jar"
                                    freshness: shelfRow.rightItem ? shelfRow.rightItem.state : "fresh"
                                    expiresIn: shelfRow.rightItem ? shelfRow.rightItem.left : ""
                                }
                            }

                            Rectangle {
                                y: 76
                                width: parent.width
                                height: 12
                                color: "#FFFDF5"
                                border.color: Theme.border
                                border.width: 2

                                Rectangle {
                                    anchors.left: parent.left
                                    anchors.right: parent.right
                                    anchors.top: parent.bottom
                                    height: 2
                                    color: Theme.coldEdge
                                }
                            }
                        }
                    }

                    Item {
                        width: shelfColumn.width
                        height: 44

                        PixelPanel {
                            anchors.horizontalCenter: parent.horizontalCenter
                            y: 8
                            width: 302
                            height: 30
                            depth: 2

                            Text {
                                anchors.centerIn: parent
                                width: parent.width - 12
                                text: "в шкафу: паста, рис, чечевица — это тоже еда"
                                color: Theme.ink
                                font.family: Theme.fontBody
                                font.pixelSize: 11
                                font.weight: Font.DemiBold
                                elide: Text.ElideRight
                                horizontalAlignment: Text.AlignHCenter
                            }
                        }
                    }
                }
            }

            // Open door edge and handle on the right.
            Rectangle {
                id: doorEdge
                anchors.right: parent.right
                anchors.top: parent.top
                anchors.bottom: parent.bottom
                width: 18
                color: Theme.fridgeBody
                border.color: Theme.ink
                border.width: 2

                Rectangle {
                    x: -6
                    y: parent.height / 2 - 16
                    width: 6
                    height: 32
                    color: Theme.ink
                }
            }
        }
    }

    Item {
        anchors.fill: parent
        visible: root.addOpen
        z: 50

        Rectangle {
            anchors.fill: parent
            color: Theme.ink
            opacity: 0.55

            MouseArea {
                anchors.fill: parent
                onClicked: root.addOpen = false
            }
        }

        PixelPanel {
            anchors.centerIn: parent
            width: parent.width - 48
            height: 152
            depth: 4

            MouseArea {
                anchors.fill: parent
                onClicked: {}
            }

            Column {
                x: 14
                y: 14
                width: parent.width - 28
                spacing: 10

                Text {
                    text: "Что кладём?"
                    color: Theme.ink
                    font.family: Theme.fontBody
                    font.pixelSize: 14
                    font.weight: Font.ExtraBold
                }

                TextField {
                    id: nameField
                    width: parent.width
                    placeholderText: "например, кефир"
                    font.family: Theme.fontBody
                    font.pixelSize: 15
                    color: Theme.ink
                    background: Rectangle {
                        color: Theme.surface
                        border.color: Theme.ink
                        border.width: 2
                    }
                }

                Row {
                    width: parent.width
                    spacing: 8

                    PixelButton {
                        width: (parent.width - 8) / 2
                        text: "Положить"
                        onClicked: {
                            const value = nameField.text.trim()
                            if (value.length > 0) {
                                fridgeModel.append({
                                    name: value,
                                    iconName: "jar",
                                    state: "fresh",
                                    left: "5 дн."
                                })
                                nameField.text = ""
                                root.addOpen = false
                            }
                        }
                    }

                    PixelButton {
                        width: (parent.width - 8) / 2
                        text: "Отмена"
                        onClicked: root.addOpen = false
                    }
                }
            }
        }
    }

    Item {
        anchors.fill: parent
        visible: root.scanOpen
        z: 50

        Rectangle {
            anchors.fill: parent
            color: Theme.ink
            opacity: 0.55

            MouseArea {
                anchors.fill: parent
                onClicked: root.scanOpen = false
            }
        }

        PixelPanel {
            anchors.centerIn: parent
            width: parent.width - 48
            height: 196
            depth: 4

            MouseArea {
                anchors.fill: parent
                onClicked: {}
            }

            Column {
                x: 14
                y: 14
                width: parent.width - 28
                spacing: 10

                Text {
                    text: "Сканер штрихкодов"
                    color: Theme.ink
                    font.family: Theme.fontBody
                    font.pixelSize: 14
                    font.weight: Font.ExtraBold
                }

                Row {
                    width: parent.width
                    height: 56
                    spacing: 2
                    clip: true

                    Repeater {
                        model: 24
                        Rectangle {
                            width: (parent.width - 23 * 2) / 24
                            height: 56
                            color: Theme.ink
                            opacity: index % 3 === 0 ? 0.45 : 1
                        }
                    }
                }

                Text {
                    text: "Молоко 3,2% · 89 ₽ · годен 2 дня"
                    color: Theme.ink
                    font.family: Theme.fontBody
                    font.pixelSize: 13
                    font.weight: Font.DemiBold
                }

                Row {
                    width: parent.width
                    spacing: 8

                    PixelButton {
                        width: (parent.width - 8) / 2
                        text: "Добавить"
                        onClicked: {
                            fridgeModel.append({
                                name: "Молоко 3,2%",
                                iconName: "milk",
                                state: "soon",
                                left: "2 дн."
                            })
                            root.scanOpen = false
                        }
                    }

                    PixelButton {
                        width: (parent.width - 8) / 2
                        text: "Отмена"
                        onClicked: root.scanOpen = false
                    }
                }
            }
        }
    }
}
