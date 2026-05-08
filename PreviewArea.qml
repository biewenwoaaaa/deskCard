import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import QtQuick.Dialogs
import QtQuick.Pdf
import deskCard 1.0

Item {
    id:id_previewArea
    signal signalGeneratePdf(string pdfPath)
    signal signal_pdfGenerated(string generateResult)

    ColumnLayout{
        anchors.fill: parent

        Rectangle{
            Layout.preferredHeight: 25
            Layout.fillWidth: true
            color: "#f0f0f0"
            //border.color: "#cccccc"
            //border.width: 1

            RowLayout{
                anchors.fill: parent
                Label {
                    text: qsTr("请选择pdf保存位置")
                }
                TextField{
                    Layout.fillWidth: true

                    id:id_pdfSaveFilePath
                    
                }
                Button{
                    text:"..."
                    onClicked: id_savePdfDialog.open();
                }
                FileDialog{
                    id:id_savePdfDialog
                    fileMode: FileDialog.SaveFile
                    title:qsTr("请选择保存位置")
                    nameFilters: ["(*.pdf)"]
                    onAccepted: {
                        id_pdfSaveFilePath.text = id_savePdfDialog.currentFile
                    }
                }

                Button{

                    id:id_buttonGenerate
                    text:qsTr("生成")
                    onClicked:{
                        if(id_pdfSaveFilePath.text===""){
                            id_pdfSaveFilePath.text=qsTr("please select pdf save path first")
                            return
                        }else{
                            signalGeneratePdf(id_pdfSaveFilePath.text)
                            id_buttonGenerate.enabled=false
                            id_buttonLoaderReset.enabled=true
                        }

                    }
                }
                Button{
                    id:id_buttonLoaderReset
                    text:qsTr("清除")
                    onClicked:{
                        //id_pdfDoc.m_closeDocument();
                        //id_pdfDoc.source="file:///D:/typst-x86_64-pc-windows-msvc/test.pdf"
                        id_pdfDoc.source=Qt.resolvedUrl("./test.pdf")
                        id_buttonLoaderReset.enabled=false
                        id_buttonGenerate.enabled=true
                    }
                }

            }
        }
        Rectangle{
            id:id_statusBar
            Layout.fillWidth: true
            Layout.preferredHeight: 20
            color: '#1bb577'

            Label{
                id:id_statusLabel
                text:qsTr("生成结果：")
            }
            Rectangle{
                id:id_movingCube
                width:20
                height: 20
                NumberAnimation {
                    target: id_movingCube
                    property: "x"
                    from:0
                    to:id_statusBar.width
                    duration: 2000
                    loops: Animation.Infinite
                    running: true
                }

                ColorAnimation on color{
                    from: "white"
                    to: "orange"
                    duration: 2000
                    loops:Animation.Infinite

                }
            }
        }
        Rectangle{
            Layout.fillHeight: true
            Layout.fillWidth: true

            color: "lightgrey"
            Label{
                anchors.centerIn: parent
                text:qsTr("PDF预览区")
                font.pointSize:20
                color:"gray"
            }
            PdfDocument{
                id:id_pdfDoc
            }
            PdfMultiPageView{
                id:id_PdfPageView
                anchors.fill: parent
                clip:true
                document: id_pdfDoc
                Component.onCompleted:{
                    id_PdfPageView.scaleToPage(width,height)
                }
               
            }
            // PdfPageImage{
            //     id:id_PDFPageImage
            //     anchors.fill: parent
            //     clip: true
            //     document: id_pdfDoc
            //     cache: false
            // }


        }
    }


    onSignal_pdfGenerated:function(generateResult){
        id_statusLabel.text=generateResult
        if(generateResult==="Success!"){
            id_pdfDoc.source=id_pdfSaveFilePath.text
            //id_pdfDoc.m_loadPdf(id_pdfSaveFilePath.text)
        }
    }
}
