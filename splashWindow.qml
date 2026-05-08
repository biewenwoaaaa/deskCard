import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
Window {
    id: id_splashWindow
    width: 400
    height: 600
    flags:  Qt.FramelessWindowHint
    visible: true

    // 启动画面内容
    Rectangle {
        anchors.fill: parent
        radius: 10

        ColumnLayout {
            anchors.fill: parent
            spacing: 2
            Text {
                Layout.fillWidth: true
                Layout.preferredHeight: 25
                horizontalAlignment: Text.AlignHCenter
                text: "有用的话，支持1块钱吧..."
                font.pixelSize: 20
                color: "white"

            }
            Image {
                Layout.fillWidth: true
                Layout.fillHeight: true
                source: "qrc:/images/images/mm_facetoface_collect_qrcode_1762184359530.png"
                visible: true
                fillMode: Image.Stretch
            }

            Rectangle{
                radius: 4
                Layout.fillWidth: true
                Layout.preferredHeight: 40
                border.width:2

                gradient: Gradient{
                    GradientStop{position:0;color:"lightgreen"}
                    GradientStop{position:1;color:"yellow"}
                }

                Label{
                    text:"点此跳过"
                    color:"white"
                    font.pointSize: 24
                    anchors.horizontalCenter: parent.horizontalCenter

                }

                MouseArea{
                    anchors.fill: parent
                    onClicked: id_splashWindow.close()
                }
            }

        }

        ColorAnimation on color {
            from: "yellow"
            to: "green"
            duration: 4000
            loops:Animation.Infinite
        }

    }



}

