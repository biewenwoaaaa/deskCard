import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import QtQuick.Dialogs
import deskCard 1.0

ApplicationWindow {
    width: 960
    height: 640
    visible: true
    title: qsTr("席位牌制作工具 by 不搞笑会死星人")

    MenuBar{
        id:id_menuBar
        padding: 5
        Menu{
            id:id_files
            title: "文件"

            MenuItem{text:qsTr("打开文件");onTriggered: id_openDialog.open()}
            MenuItem{text:qsTr("保存文件");onTriggered: id_saveDialog.open()}
        }
        Menu{
            id:id_about
            title: "关于"
            MenuItem{text:qsTr("软件版本");onTriggered: id_versionDialog.open()}
            MenuItem{text:qsTr("联系作者"); onTriggered: id_contactMeDialog.open()}
        }
        // 打开文件对话框
        FileDialog {
            id: id_openDialog
            title: "选择要打开的文件"
            fileMode: FileDialog.OpenFile
            nameFilters: [" (*.deskCard)"]
            onAccepted:{
               let config=id_fileManager.m_loadConfigFromFile(id_openDialog.currentFile)
               id_operateArea.m_loadConfigsFromObject(config)
            }
        }
        
        FileManager{
            id:id_fileManager
            
        }

        // 保存文件对话框
        FileDialog {
            id: id_saveDialog
            title: "选择保存位置和文件名"
            fileMode: FileDialog.SaveFile
            nameFilters: ["(*.deskCard)"]
            onAccepted:{
               let config=id_operateArea.m_obtainConfigsForSaving()
               id_fileManager.m_saveConfigToFile(id_saveDialog.currentFile,config)
            }
        }

        MessageDialog{
            id:id_contactMeDialog
            buttons: MessageDialog.Ok

            text: qsTr("有新的软件需求call我")
            informativeText: qsTr("作者邮箱2445350070@qq.com")
            
        }

        MessageDialog{
            id:id_versionDialog
            buttons: MessageDialog.Ok

            text: qsTr("软件版本")
            informativeText: qsTr("0.1")
        }

    }
    Rectangle {//bar under menubar
        width: parent.width
        height: 1
        color: "#cccccc"
        anchors.top: id_menuBar.bottom
        z: 2
    }


    RowLayout{
        anchors.top: id_menuBar.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom

        spacing: 2
        OperateArea{
            Layout.fillHeight: true
            Layout.fillWidth: true
            id:id_operateArea

            onSignal_pdfGenerated: function(generateResult){
                id_previewArea.signal_pdfGenerated(generateResult)
            }
        }

        PreviewArea{
            Layout.fillHeight: true
            Layout.fillWidth: true
            id:id_previewArea
            onSignalGeneratePdf: function(pdfPath){
                id_operateArea.signalGeneratePdf(pdfPath)
            }
        }

    }

}
