
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    visible: true
    width: 900
    height: 650
    title: "BD Manager"

    FontLoader {
        id: japaneseFont
        source: "qrc:/qt/qml/BDManagerWeb/fonts/HiraginoW3.ttc"
    }

    property bool showDiscList: false
    property bool isLoggedIn: false
    property bool isRegisterMode: false

    property string userId: ""
    property string idToken: ""
    property string refreshToken: ""
    property string authMessage: ""

    Connections {
        target: firebaseAuth

        function onAuthSucceeded(uid, token, refresh) {
            userId = uid
            idToken = token
            refreshToken = refresh
            isLoggedIn = true
            authMessage = ""
        }

        function onAuthError(message) {
            authMessage = message
        }

        function onAuthSignedOut() {
            isLoggedIn = false
            userId = ""
            idToken = ""
            refreshToken = ""
            emailField.text = ""
            passwordField.text = ""
            showDiscList = false
        }
    }

    ListModel {
        id: discModel

        ListElement {
            number: "1"
            name: "映画保存用"
            count: "12"
            genre: "洋画"
            type: "BD-R"
            remaining: "1:14"
        }
        ListElement {
            number: "2"
            name: "ドラマ保存用"
            count: "18"
            genre: "ドラマ"
            type: "BD-RE"
            remaining: "0:39"
        }
        ListElement {
            number: "3"
            name: "アニメ保存用"
            count: "25"
            genre: "アニメ"
            type: "BD-R"
            remaining: "0:13"
        }
    }

    // 新規登録画面
    Dialog {
        id: newDiscDialog
        title: "ディスク新規登録"
        modal: true
        anchors.centerIn: parent
        width: 400
        standardButtons: Dialog.Ok | Dialog.Cancel

        onOpened: {
            numberField.text = String(discModel.count + 1)
            nameField.text = ""
            remainingField.text = ""
            genreBox.currentIndex = 0
            typeBox.currentIndex = 0
        }

        onAccepted: {
            if (numberField.text.trim() === "") {
                return
            }

            discModel.append({
                number: numberField.text,
                name: nameField.text,
                count: "0",
                genre: genreBox.currentText,
                type: typeBox.currentText,
                remaining: remainingField.text
            })
        }

        contentItem: ColumnLayout {
            spacing: 12

            Label {
                text: "ディスク番号"
                font.family: japaneseFont.name
            }
            TextField {
                id: numberField
                Layout.fillWidth: true
                inputMethodHints: Qt.ImhPreferLatin
            }

            Label {
                text: "ディスク名"
                font.family: japaneseFont.name
            }
            TextField {
                id: nameField
                Layout.fillWidth: true
            }

            Label {
                text: "ディスク種類"
                font.family: japaneseFont.name
            }
            ComboBox {
                id: typeBox
                Layout.fillWidth: true
                model: ["BD-R", "BD-RE"]
            }

            Label {
                text: "ジャンル"
                font.family: japaneseFont.name
            }
            ComboBox {
                id: genreBox
                Layout.fillWidth: true
                model: [
                    "未設定",
                    "アニメ",
                    "大河ドラマ",
                    "中国ドラマ",
                    "ミステリー",
                    "SFドラマ",
                    "邦画",
                    "洋画",
                    "音楽",
                    "ドキュメンタリー",
                    "その他"
                ]
            }

            Label {
                text: "残量"
                font.family: japaneseFont.name
            }
            TextField {
                id: remainingField
                Layout.fillWidth: true
                placeholderText: "例：1:14"
                inputMethodHints: Qt.ImhPreferLatin
            }
        }
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 30
        spacing: 20

        // ログイン画面
        ColumnLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 15
            visible: !isLoggedIn

            Item {
                Layout.fillHeight: true
            }

            Label {
                text: "BD Manager"
                font.family: japaneseFont.name
                font.pixelSize: 32
                font.bold: true
                Layout.alignment: Qt.AlignHCenter
            }

            Label {
                text: isRegisterMode ? "新規ユーザー登録" : "ログイン"
                font.family: japaneseFont.name
                font.pixelSize: 20
                Layout.alignment: Qt.AlignHCenter
            }

            TextField {
                id: emailField
                Layout.fillWidth: true
                Layout.maximumWidth: 350
                Layout.alignment: Qt.AlignHCenter
                placeholderText: "メールアドレス"
            }

            TextField {
                id: passwordField
                Layout.fillWidth: true
                Layout.maximumWidth: 350
                Layout.alignment: Qt.AlignHCenter
                placeholderText: "パスワード"
                echoMode: TextInput.Password
            }

            Label {
                text: authMessage
                color: "red"
                Layout.alignment: Qt.AlignHCenter
                wrapMode: Text.WordWrap
            }

            Button {
                text: isRegisterMode ? "新規登録" : "ログイン"
                font.family: japaneseFont.name
                Layout.alignment: Qt.AlignHCenter

                onClicked: {
                    authMessage = ""

                    if (isRegisterMode) {
                        firebaseAuth.registerUser(
                            emailField.text,
                            passwordField.text
                        )
                    } else {
                        firebaseAuth.login(
                            emailField.text,
                            passwordField.text
                        )
                    }
                }
            }

            Button {
                text: isRegisterMode
                      ? "ログイン画面に戻る"
                      : "新規ユーザー登録"
                font.family: japaneseFont.name
                Layout.alignment: Qt.AlignHCenter

                onClicked: {
                    isRegisterMode = !isRegisterMode
                    authMessage = ""
                }
            }

            Item {
                Layout.fillHeight: true
            }
        }

        // トップ画面
        ColumnLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 20
            visible: isLoggedIn && !showDiscList


            Item {
                Layout.fillHeight: true
            }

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
                onClicked: showDiscList = true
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

            Item {
                Layout.fillHeight: true
            }
        }

        // ディスク一覧画面
        ColumnLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 12
            visible: isLoggedIn && showDiscList

            RowLayout {
                Layout.fillWidth: true

                Label {
                    text: "ディスク一覧"
                    font.family: japaneseFont.name
                    font.pixelSize: 28
                    font.bold: true
                    Layout.fillWidth: true
                }

                Button {
                    text: "新規登録"
                    font.family: japaneseFont.name
                    onClicked: newDiscDialog.open()
                }

                Button {
                    text: "戻る"
                    font.family: japaneseFont.name
                    onClicked: showDiscList = false
                }
            }

            Rectangle {
                Layout.fillWidth: true
                height: 1
                color: "#aaaaaa"
            }

            // 見出し
            Rectangle {
                Layout.fillWidth: true
                height: 42
                color: "#e5e5e5"

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 8
                    anchors.rightMargin: 8
                    spacing: 8

                    Label {
                        text: "No."
                        Layout.preferredWidth: 45
                    }
                    Label {
                        text: "ディスク名"
                        Layout.fillWidth: true
                    }
                    Label {
                        text: "番組数"
                        Layout.preferredWidth: 65
                    }
                    Label {
                        text: "ジャンル"
                        Layout.preferredWidth: 85
                    }
                    Label {
                        text: "種類"
                        Layout.preferredWidth: 65
                    }
                    Label {
                        text: "残量"
                        Layout.preferredWidth: 65
                    }
                }
            }

            ListView {
                Layout.fillWidth: true
                Layout.fillHeight: true
                clip: true
                spacing: 4
                model: discModel

                delegate: Rectangle {
                    width: ListView.view.width
                    height: 52
                    color: index % 2 === 0 ? "#ffffff" : "#f5f5f5"
                    border.color: "#dddddd"

                    RowLayout {
                        anchors.fill: parent
                        anchors.leftMargin: 8
                        anchors.rightMargin: 8
                        spacing: 8

                        Label {
                            text: number
                            Layout.preferredWidth: 45
                        }
                        Label {
                            text: name
                            Layout.fillWidth: true
                        }
                        Label {
                            text: count
                            Layout.preferredWidth: 65
                        }
                        Label {
                            text: genre
                            Layout.preferredWidth: 85
                        }
                        Label {
                            text: type
                            Layout.preferredWidth: 65
                        }
                        Label {
                            text: remaining
                            Layout.preferredWidth: 65
                        }
                    }
                }
            }
            Button {
                text: "ログアウト"
                font.family: japaneseFont.name
                Layout.alignment: Qt.AlignHCenter

                onClicked: {
                    firebaseAuth.logout()
                }
            }
        }
    }
}
