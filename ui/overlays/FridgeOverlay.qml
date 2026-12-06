import QtQuick
import GetBy

// Fridge contents opened from the kitchen scene or from a quick button.
Item {
    id: root

    signal closed()

    property bool active: false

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
                title: "ХОЛОДИЛЬНИК"
                onClosed: root.closed()
            }

            PixelPanel {
                width: parent.width
                height: parent.height - 42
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
    }
}
