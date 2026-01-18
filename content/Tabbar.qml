// import QtQuick 6.2
// import QtQuick.Controls 6.2
// import QtQuick.Layouts 6.2

// Item {
//     TabBar {
//         id: bar
//         width: parent.width
//         TabButton {
//             text: qsTr("Общий вид")
//         }
//         TabButton {
//             text: qsTr("Цель")
//         }
//         TabButton {
//             text: qsTr("Среда")
//         }
//     }

//     StackLayout {
//         width: parent.width
//         currentIndex: bar.currentIndex
//         Item {
//             id: homeTab
//         }
//         Item {
//             id: discoverTab
//         }
//         Item {
//             id: activityTab
//         }
//     }

// }


import QtQuick 6.2
import QtQuick.Controls 6.2
import QtQuick.Layouts 6.2

Item {
    id: root
    property var barIndex: bar.currentIndex

    TabBar {
        id: bar
        width: parent.width
        TabButton {
            text: qsTr("Общий вид")
        }
        TabButton {
            text: qsTr("Цель")
        }
        TabButton {
            text: qsTr("Среда")
        }
    }

    StackLayout {
        width: parent.width
        height: parent.height - bar.height
        anchors.top: bar.bottom
        currentIndex: bar.currentIndex

        Item {
            id: homeTab
            // Image {
            //     anchors.fill: parent
            //     anchors.margins: 10
            //     source: "images/drone_place.jpeg"
            //     fillMode: Image.PreserveAspectFit
            // }

            Image {
                    id: mainImage
                    anchors {
                        top: parent.top
                        left: parent.left
                        right: parent.right
                        bottom: parent.bottom
                        margins: 10
                    }
                    source: "images/drone_place.jpeg"
                    fillMode: Image.PreserveAspectFit
                }

                // Второе изображение в 4 раза меньше
            Rectangle {
                   id: smallImageFrame
                   width: mainImage.paintedWidth / 3  // в 2 раза меньше по ширине
                   height: mainImage.paintedHeight / 3 // в 2 раза меньше по высоте
                   anchors.centerIn: mainImage

                   // Красная рамка
                   border {
                       width: 5
                       color: "red"
                   }
                   radius: 5
                   color: "transparent"

                   Image {
                       anchors.fill: parent
                       anchors.margins: 2
                       source: "images/drone_photo_clear.png" // или другой путь
                       fillMode: Image.PreserveAspectFit
                   }
               }
        }

        Item {
            id: discoverTab
            Image {
                anchors.fill: parent
                anchors.margins: 10
                source: "images/drone_photo_clear.png" //"images/drone_photo.jpg"
                fillMode: Image.PreserveAspectFit
            }
        }

        Item {
            id: activityTab
            Image {
                anchors.fill: parent
                anchors.margins: 10
                source: "images/drone_place.jpeg"
                fillMode: Image.PreserveAspectFit
            }
        }
    }
}
