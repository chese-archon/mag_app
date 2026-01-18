// import QtQuick 6.2
// import QtQuick.Controls 6.2
// import QtQuick.Layouts 6.2

// import TestApp

// Window {
//     width: 600
//     height: 800

//     visible: true
//     title: "TestApp"

//     Screen01 {
//         id: mainScreen
//         width: parent.width
//         height: parent.height
//     }

//     // Контейнер для панелей управления
//     Item {
//         id: controlPanelsContainer
//         visible: controlPanelButton.opened_control
//         anchors.top: parent.top
//         anchors.left: parent.left
//         //width: allControls.control_visible ? allControls.width : 0
//         width: controlPanelButton.opened_control ? 200 : 0

//         // Первая панель управления
//         ControlPanel {
//             id: controlPanel1
//             //visible: tabPanel.currentIndex === 0
//             visible: tabBar.currentIndex === 0
//             anchors.fill: parent
//         }

//         // Вторая панель управления
//         TargetSettings {
//             id: controlPanel2
//             //visible: tabPanel.currentIndex === 1
//             visible: tabBar.currentIndex === 1
//             anchors.fill: parent
//         }

//         // Третья панель управления
//         BackgroundSettings {
//             id: controlPanel3
//             //visible: tabPanel.currentIndex === 2
//             visible: tabBar.currentIndex === 2
//             anchors.fill: parent
//         }
//     }

//         Button {
//             id: controlPanelButton
//             property bool opened_control: true
//             text: controlPanelButton.opened_control ? "скрыть" : "открыть"
//             onClicked: {
//                 controlPanelButton.opened_control = !controlPanelButton.opened_control
//                 //allControls.control_visible = !allControls.control_visible
//             }
//             z: 1
//             anchors.top: parent.top
//             anchors.left: controlPanelButton.opened_control ? controlPanelsContainer.right : parent.left
//             anchors.topMargin: 50
//         }

//         Tabbar {
//             id: tabBar
//             //anchors.fill: parent
//             anchors.top: parent.top
//             anchors.left: controlPanelButton.opened_control ? controlPanelsContainer.right : parent.left
//             anchors.bottom: parent.bottom
//             anchors.right: parent.right
//         }
// }

import QtQuick 6.2
import QtQuick.Controls 6.2
import QtQuick.Layouts 6.2

import TestApp

Window {
    width: 600
    height: 800

    visible: true
    title: "TestApp"

    Screen01 {
        id: mainScreen
        width: parent.width
        height: parent.height
    }

    // Контейнер для панелей управления
    Rectangle {
        id: controlPanelsContainer
        visible: controlPanelButton.opened_control
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.bottom: parent.bottom // растягиваем на всю высоту
        width: controlPanelButton.opened_control ? 200 : 0
        color: "#f0f0f0" // светлый фон для видимости
        border.color: "#cccccc"
        border.width: 1
        z: 1 // помещаем поверх Screen01

        // Первая панель управления
        ControlPanel {
            id: controlPanel1
            // visible: tabPanel.currentIndex === 0 // используем tabPanel как было
            visible: tabPanel.barIndex === 0
            anchors.fill: parent
        }

        // Вторая панель управления
        TargetSettings {
            id: controlPanel2
            visible: tabPanel.barIndex === 1 // используем tabPanel как было
            anchors.fill: parent
        }

        // Третья панель управления
        BackgroundSettings {
            id: controlPanel3
            visible: tabPanel.barIndex === 2 // используем tabPanel как было
            anchors.fill: parent
        }
    }

    Button {
        id: controlPanelButton
        property bool opened_control: true
        text: controlPanelButton.opened_control ? "скрыть" : "открыть"
        onClicked: {
            controlPanelButton.opened_control = !controlPanelButton.opened_control
        }
        z: 2 // выше всех
        anchors.top: parent.top
        anchors.left: controlPanelButton.opened_control ? controlPanelsContainer.right : parent.left
        anchors.topMargin: 50
    }

    // Ваш исходный Tabbar - оставляем как было
    Tabbar {
        id: tabPanel
        anchors.top: parent.top
        anchors.left: controlPanelButton.opened_control ? controlPanelsContainer.right : parent.left
        anchors.bottom: parent.bottom
        anchors.right: parent.right
    }
}
