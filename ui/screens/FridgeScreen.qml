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
            anchors.bottom: parent.bottom
            anchors.leftMargin: 12
            anchors.rightMargin: 12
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

        Rectangle {
            id: fridge
            anchors.top: header.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: actions.top
            anchors.leftMargin: 12
            anchors.rightMargin: 12
            anchors.topMargin: 2
            anchors.bottomMargin: 10
            color: Theme.teal
            border.color: Theme.border
            border.width: 4
            radius: Theme.radius

            Rectangle {
                anchors.left: parent.left
                anchors.top: parent.top
                anchors.bottom: parent.bottom
                width: 6
                color: Theme.border
                opacity: 0.18
            }

            Rectangle {
                anchors.right: parent.right
                anchors.top: parent.top
                anchors.bottom: parent.bottom
                width: 6
                color: Theme.border
                opacity: 0.18
            }

            Column {
                anchors.fill: parent
                anchors.margins: 12
                spacing: 10

                Rectangle {
                    width: parent.width
                    height: 10
                    color: Theme.surface
                    opacity: 0.55
                }

                Flickable {
                    width: parent.width
                    height: parent.height - 20
                    contentWidth: width
                    contentHeight: shelfColumn.height
                    clip: true
                    boundsBehavior: Flickable.StopAtBounds

                    Column {
                        id: shelfColumn
                        width: parent.width
                        spacing: 10

                        Repeater {
                            model: Math.ceil(fridgeModel.count / 2)

                            delegate: Item {
                                id: rowItem
                                width: shelfColumn.width
                                height: 84

                                property var leftItem: fridgeModel.get(index * 2)
                                property var rightItem: fridgeModel.get(index * 2 + 1)

                                Row {
                                    width: rowItem.width
                                    spacing: 8

                                    FoodCard {
                                        width: (rowItem.width - 8) / 2
                                        visible: rowItem.leftItem !== undefined
                                        name: rowItem.leftItem ? rowItem.leftItem.name : ""
                                        iconName: rowItem.leftItem ? rowItem.leftItem.iconName : "jar"
                                        freshness: rowItem.leftItem ? rowItem.leftItem.state : "fresh"
                                        expiresIn: rowItem.leftItem ? rowItem.leftItem.left : ""
                                    }

                                    FoodCard {
                                        width: (rowItem.width - 8) / 2
                                        visible: rowItem.rightItem !== undefined
                                        name: rowItem.rightItem ? rowItem.rightItem.name : ""
                                        iconName: rowItem.rightItem ? rowItem.rightItem.iconName : "jar"
                                        freshness: rowItem.rightItem ? rowItem.rightItem.state : "fresh"
                                        expiresIn: rowItem.rightItem ? rowItem.rightItem.left : ""
                                    }
                                }

                                Rectangle {
                                    anchors.left: parent.left
                                    anchors.right: parent.right
                                    anchors.bottom: parent.bottom
                                    height: 8
                                    color: Theme.surface
                                    border.color: Theme.border
                                    border.width: 2
                                }
                            }
                        }

                        Rectangle {
                            width: parent.width
                            height: 38
                            color: Theme.surface
                            border.color: Theme.border
                            border.width: 2
                            radius: Theme.radius
                            rotation: -1

                            Text {
                                anchors.centerIn: parent
                                width: parent.width - 16
                                text: "в шкафу: паста, рис, чечевица — это тоже еда"
                                color: Theme.ink
                                font.family: Theme.fontBody
                                font.pixelSize: 11
                                font.weight: Font.DemiBold
                                wrapMode: Text.WordWrap
                                horizontalAlignment: Text.AlignHCenter
                            }
                        }
                    }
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

        Rectangle {
            anchors.centerIn: parent
            width: parent.width - 48
            height: 220
            color: Theme.surface
            border.color: Theme.border
            border.width: 3
            radius: Theme.radius

            MouseArea {
                anchors.fill: parent
                onClicked: {}
            }

            Column {
                anchors.fill: parent
                anchors.margins: 14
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
                        border.color: Theme.border
                        border.width: 2
                        radius: Theme.radius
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

        Rectangle {
            anchors.centerIn: parent
            width: parent.width - 48
            height: 250
            color: Theme.surface
            border.color: Theme.border
            border.width: 3
            radius: Theme.radius

            MouseArea {
                anchors.fill: parent
                onClicked: {}
            }

            Column {
                anchors.fill: parent
                anchors.margins: 14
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
