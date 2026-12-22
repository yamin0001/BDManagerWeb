import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    visible: true
    width: 800
    height: 600
    title: "BD Manager"

    FontLoader {
        id: japaneseFont
        source: "qrc:/qt/qml/BDManagerWeb/fonts/HiraginoW3.ttc"
    }

    ColumnLayout {
        anchors.centerIn: parent
        spacing: 20

        Label {
            text: "BD Manager"
            font.family: japaneseFont.name
            font.pixelSize: 32
            font.bold: true
            Layout.alignment: Qt.AlignHCenter
        }

        Label {
            text: "ブルーレイ録画管理"
            font.family: japaneseFont.name
            font.pixelSize: 18
            Layout.alignment: Qt.AlignHCenter
        }

        Button {
            text: "ディスク一覧"
            font.family: japaneseFont.name
            Layout.alignment: Qt.AlignHCenter
        }

        Button {
            text: "写真から登録"
            font.family: japaneseFont.name
            Layout.alignment: Qt.AlignHCenter
        }

        Button {
            text: "番組検索"
            font.family: japaneseFont.name
            Layout.alignment: Qt.AlignHCenter
        }
    }
}
