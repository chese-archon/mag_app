import QtQuick 6.2
import QtQuick.Controls 6.2
import QtQuick.Layouts 6.2


ColumnLayout {
    Layout.topMargin: 150//
    Layout.minimumWidth: 200
    //Layout.fillHeight: true
    height: parent.height
    spacing: 5

    Text {
        text: "Панель управления"
        Layout.alignment: Qt.AlignCenter
        font.pixelSize : 18
        font.bold: true
        Layout.topMargin: 10
        Layout.bottomMargin: 20
    }

    Text {
        text: "Оптические искажения"
        Layout.alignment: Qt.AlignHCenter
    }

    Slider {
        from: 1
        value: 5
        to: 100
    }

    Text {
        text: "Атмосферные эффекты"
        Layout.alignment: Qt.AlignHCenter
    }

    Slider {
        from: 1
        value: 5
        to: 100
    }


    // Rectangle {
    //     //anchors.fill: parent
    //     //height: parent.height
    //     width: 200//parent.width
    //     height: 200//parent.height
    //     Layout.alignment: Qt.AlignVCenter



    //     color: "yellow"
    // }
    Button {
        id: updateTargetView
        text: "Применить"
        Layout.alignment: Qt.AlignHCenter
    }

    Item {
            Layout.fillHeight: true // Пустой элемент, занимающий оставшееся пространство
        }
}

/*import QtQuick 6.2
import QtQuick.Controls 6.2
import QtQuick.Layouts 6.2


ColumnLayout {
    Layout.topMargin: 150//
    Layout.minimumWidth: 200
    //Layout.fillHeight: true
    height: parent.height

    Text {
        text: "Панель управления"
        Layout.alignment: Qt.AlignCenter
        font.pixelSize : 18
        font.bold: true
    }

    Text {
        text: "Размытие"
        Layout.alignment: Qt.AlignCenter
    }

    Slider {
        from: 1
        value: 25
        to: 100
    }

    Text {
        text: "Панель управления"
        Layout.alignment: Qt.AlignCenter
    }

    // Rectangle {
    //     //anchors.fill: parent
    //     //height: parent.height
    //     width: 200//parent.width
    //     height: 200//parent.height
    //     Layout.alignment: Qt.AlignVCenter



    //     color: "yellow"
    // }
    Button {
        id: updateTargetView
        text: "Применить"
    }
}*/
