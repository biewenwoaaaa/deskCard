import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import Qt.labs.qmlmodels
import QtQuick.Dialogs
import deskCard 1.0
Item {

    signal signalGeneratePdf(string pdfPath)
    signal signal_pdfGenerated(string generateResult)
     
    function m_obtainConfigsForSaving(){
        var configObj={}
        configObj.pageWidth=id_TextFieldPageWidth.text
        configObj.pageHeight=id_TextFieldPageHeight.text
        configObj.rowCount=id_SpinBoxRowCount.value
        if(id_TextFieldlogoPath.text!==""){
            configObj.logoPath=id_TextFieldlogoPath.text
        }else{
            configObj.logoPath="none"
        }
        configObj.logoScale=id_ComboBoxLogoScale.displayText
        configObj.fontSettings=id_FontSettingTableModel.m_obtainFontSettingsForSaving()
        configObj.wordsList=id_WordsListModel.m_obtainWordsListForSaving()
        return configObj
    }
    function m_loadConfigsFromObject(configObj){
        id_TextFieldPageWidth.text=configObj.pageWidth
        id_TextFieldPageHeight.text=configObj.pageHeight
        id_SpinBoxRowCount.value=configObj.rowCount
        if(configObj.logoPath!=="none"){
            id_TextFieldlogoPath.text=configObj.logoPath
            id_checkBoxAddLogo.checked=true
            id_TextFieldlogoPath.enabled=true
        }else{
            id_checkBoxAddLogo.checked=false
            id_TextFieldlogoPath.enabled=false
        }
        id_ComboBoxLogoScale.value=configObj.logoScale
        id_FontSettingTableModel.m_loadFontSettingsFromList(configObj.fontSettings)
        id_WordsListModel.m_loadWordsListFromlist(configObj.wordsList)
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 6

        RowLayout {
            Layout.fillWidth: true
            Label {
                id: id_labelChoosePaper
                text: qsTr("请选择纸张尺寸(支持自定义)")
            }
            ComboBox {
                Layout.fillWidth: true
                id: id_paperSizeCombo
                //width: 200
                model: [{
                        "name": "A4 (210 × 297 mm)",
                        "width": 210,
                        "height": 297
                    }, {
                        "name": "A3 (297 × 420 mm)",
                        "width": 297,
                        "height": 420
                    }, {
                        "name": "A5 (148 × 210 mm)",
                        "width": 148,
                        "height": 210
                    }, {
                        "name": "A2 (420 × 594 mm)",
                        "width": 420,
                        "height": 594
                    }, {
                        "name": "A1 (594 × 841 mm)",
                        "width": 594,
                        "height": 841
                    }, {
                        "name": "A0 (841 × 1189 mm)",
                        "width": 841,
                        "height": 1189
                    }, {
                        "name": "Letter (216 × 279 mm)",
                        "width": 216,
                        "height": 279
                    }, {
                        "name": "Legal  (216 × 356 mm)",
                        "width": 216,
                        "height": 356
                    }, {
                        "name": "自定义"
                    }]

                textRole: "name"

                onCurrentIndexChanged: {
                    if (currentIndex === model.length - 1) {
                        id_TextFieldPageWidth.enabled = true
                        id_TextFieldPageHeight.enabled = true
                    } else {
                        id_TextFieldPageWidth.enabled = false
                        id_TextFieldPageHeight.enabled = false
                        id_TextFieldPageWidth.text =  model[currentIndex].width
                        id_TextFieldPageHeight.text = model[currentIndex].height
                    }
                }
            }
        }
        RowLayout {
            Layout.fillWidth: true
            Label {

                text: qsTr("自定义纸张宽度(mm):")
            }
            TextField {
                id: id_TextFieldPageWidth
                Layout.fillWidth: true
                placeholderText: "210"
                inputMethodHints: Qt.ImhDigitsOnly // 只允许数字键盘输入
                validator: IntValidator {
                    bottom: 0
                } // 限制为整数，可根据需求设置范围
            }
            Label {

                text: qsTr("自定义纸张高度(mm):")
            }
            TextField {
                id: id_TextFieldPageHeight
                Layout.fillWidth: true
                placeholderText: "297"
                inputMethodHints: Qt.ImhDigitsOnly // 只允许数字键盘输入
                validator: IntValidator {
                    bottom: 0
                } // 限制为整数，可根据需求设置范围
            }
        }
        RowLayout {
            Layout.fillWidth: true
            Label {
                text: qsTr("每半页纸有几行文字(注意，半页纸就是只算对称单侧，另一侧不算):")
            }
            SpinBox {

                id: id_SpinBoxRowCount
                Layout.fillWidth: true
                from: 0
                to: 20
                property int previousValue: value  // 保存旧值

                onValueChanged: {  // 任何方式改变都会触发
                    let diff = value - previousValue

                    if (diff > 0) {
                        // 增加了 diff 行

                        id_FontSettingTableModel.insertRows(id_FontSettingTableModel.rowCount(),diff);
                        id_WordsListModel.insertRows(id_WordsListModel.rowCount(),diff);

                    } else if (diff < 0) {
                        // 减少了 -diff 行

                        id_FontSettingTableModel.removeRows(id_FontSettingTableModel.rowCount()+diff,-diff);
                        id_WordsListModel.removeRows(id_WordsListModel.rowCount()+diff,-diff);

                    }

                    previousValue = value  // ✅ 更新旧值
                }
            }
        }

        RowLayout{
            Layout.fillWidth:true
            CheckBox{
                //checked:false
                id:id_checkBoxAddLogo  
                text:qsTr("添加Logo")
                onToggled: {
                    if(checkState===Qt.Checked){
                        id_logoDialog.open();
                        id_TextFieldlogoPath.enabled=true;
                    }else{
                        id_TextFieldlogoPath.enabled=false
                    };
                }
            }
            Label{
                text:qsTr("Logo路径：")
            }

            TextField{
                id:id_TextFieldlogoPath
                Layout.fillWidth: true
                text:id_logoDialog.currentFile
                enabled: false
            }
            FileDialog{
                id:id_logoDialog
                title: "选择要打开的Logo文件"
                fileMode: FileDialog.OpenFile
                nameFilters: ["图片文件(*.jpg *.png *.jpeg)"]
            }
            Label{
                text:qsTr("logo放缩(%):")
            }

            SpinBox{
                Layout.preferredWidth: id_SpinBoxRowCount.width

                id:id_ComboBoxLogoScale
                from: 90
                to:120
                stepSize: 10
                value:100
            }

        }


        Rectangle {
            id: id_FontTableContainer
            Layout.fillHeight: true
            Layout.fillWidth: true
            border.width: 1
            border.color:"#cccccc"
            color:"#f6f5f5"


            FontSettingsTableModel{
                id:id_FontSettingTableModel
            }

            readonly property int myDefineheaderWidth: 60
            readonly property int myDefineheaderHeight: 30
           
            // 左上角装饰单元格（填充 HorizontalHeaderView 和 VerticalHeaderView 之间的空白）
            Rectangle {
                id: id_cornerCell
                anchors.left: parent.left
                anchors.top: parent.top
                width: parent.myDefineheaderWidth
                height: parent.myDefineheaderHeight
                Label{
                    anchors.centerIn: parent
                    text:qsTr("字体设置")
                }

                color: "#f6f5f5"  // 与行头颜色一致
                border.width: 1
                border.color: "#d9d8d8"
                
            }

            // 水平表头（列头）
            HorizontalHeaderView {
                id: id_horizontalHeaderView
                anchors.left: id_cornerCell.right
                anchors.top: parent.top
                anchors.right: parent.right
                height: parent.myDefineheaderHeight
                syncView: id_tableView
                clip: true

                columnWidthProvider: function(column) {
                    return (id_horizontalHeaderView.width ) / id_FontSettingTableModel.columnCount()
                }
                // 从 TableModel 的列名数组中获取列头数据
                model: ["字体大小", "字体颜色", "字体粗细","横向位置","纵向位置"]
                
                delegate: Rectangle {
                    implicitHeight: id_FontTableContainer.myDefineheaderHeight
                    color:"#f6f5f5"
                    border.width: 1
                    border.color: "#d9d8d8"
                    
                    Label {
                        text: modelData  // modelData 是 columnHeaderNames 数组中的每个元素
                        anchors.centerIn: parent
                        
                    }
                }
            }

            // 垂直表头（行头）
            VerticalHeaderView {
                id: id_verticalHeaderView
                anchors.top: id_cornerCell.bottom
                anchors.left: parent.left
                anchors.bottom: parent.bottom
                width: parent.myDefineheaderWidth
                syncView: id_tableView
                clip: true
                

                delegate: Rectangle {
                    implicitWidth: id_FontTableContainer.myDefineheaderWidth
                    implicitHeight: id_FontTableContainer.myDefineheaderHeight
                    color:"#f6f5f5"
                    border.width: 1
                    border.color: "#d9d8d8"
                    
                    Label {
                        // 如果 rowHeaderNames 有值，显示行名；否则显示行号（row + 1）
                        text: "第"+(row+1)+"行"
                        anchors.centerIn: parent
                    
                    }
                }
            }

            // 表格主体
            TableView {
                id: id_tableView
                anchors.left: id_verticalHeaderView.right
                anchors.top: id_horizontalHeaderView.bottom
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                clip: true
                columnWidthProvider: function(column) {
                    return (id_tableView.width ) / model.columnCount()
                }
                rowHeightProvider: function(row){
                    return id_FontTableContainer.myDefineheaderHeight
                }

                // 使用上面定义的 TableModel
                model: id_FontSettingTableModel

                delegate: DelegateChooser{
                    DelegateChoice{
                        column:0
                        delegate:Slider {
                            value: model.fontSize
                            onPressedChanged: {
                                if(!pressed)
                                    model.fontSize= value
                            }
                            from:10
                            to:200
                        }

                    }

                    DelegateChoice{
                        column:1
                        delegate:Rectangle {
                            color: model.fontColor
                            border.width: 2
                            border.color: "#cccccc"
                            radius: 2
                            MouseArea{
                                anchors.fill:parent
                                onClicked:{
                                    id_colorDialog.open()
                                }
                            }
                            ColorDialog{
                                id:id_colorDialog
                                onAccepted:model.fontColor=selectedColor

                            }
                        }
                    }
                    DelegateChoice{
                        column:2
                        delegate:SpinBox {
                            value: model.fontStroke
                            onValueChanged: model.fontStroke=value
                            from:0
                            to:10
                        }
                    }
                    DelegateChoice{
                        column:3
                        delegate:Slider {
                            value: model.lineXPos
                            onPressedChanged: {
                                if(!pressed)
                                    model.lineXPos= value
                            }
                            from:-2
                            to:2
                        }

                    }
                    DelegateChoice{
                        column:4
                        delegate:Slider {
                            value: model.lineYPos
                            onPressedChanged: {
                                if(!pressed)
                                    model.lineYPos= value
                            }
                            from:-1
                            to:1
                        }

                    }

                }
            }

            

        }
        Label{
            Layout.fillWidth: true
            text:"请输入各行内容，分号\";\"隔开表示下页中的这一行；文字间可+空格，首空格忽略"
            elide: Text.WordWrap
        }

        ListView{
            id:id_WordsListView
            Layout.fillHeight: true
            Layout.fillWidth: true
            clip:true
            readonly property int delegateCellHeight:60

            model: WordsListModel{id:id_WordsListModel}

            ScrollBar.vertical: ScrollBar{
                policy: ScrollBar.AlwaysOn
            }

            delegate: Rectangle{
                width:ListView.view.width
                height: id_WordsListView.delegateCellHeight
                color:"#f6f5f5"
                border.width: 1
                border.color: "#cccccc"
                RowLayout{
                    anchors.fill: parent
                    spacing: 2
                    Label{
                        text:"第"+(index+1)+"行"
                        Layout.preferredWidth: 42
                    }
                    ScrollView{
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        ScrollBar.horizontal.policy:ScrollBar.AlwaysOff
                        TextArea{
                            wrapMode: TextArea.Wrap
                            placeholderText: "请输入本行内容，不同页之间用“;或者；”隔开"
                            rightPadding:id_WordsListView.ScrollBar.vertical.width
                            text:model.display
                            onEditingFinished:model.edit=text
                        }
                        
                    }
                }
            }
        }
    }

    GenerateTypstFile{
        id:id_generateTypstFile

    }
    onSignalGeneratePdf: function(pdfPath){
        //console.log(pdfPath+"OperateArea received")
        id_generateTypstFile.m_addConfigToTypst("pageWidth",id_TextFieldPageWidth.text+"mm")
        id_generateTypstFile.m_addConfigToTypst("pageHeight",id_TextFieldPageHeight.text+"mm")
        if(id_TextFieldlogoPath.text!==""&&id_checkBoxAddLogo.checked){
            id_generateTypstFile.m_addConfigToTypst("logo",id_TextFieldlogoPath.text)
        }else{
            id_generateTypstFile.m_addConfigToTypst("logo","none")
        }
        
        id_generateTypstFile.m_addConfigToTypst("logoScale",id_ComboBoxLogoScale.displayText+"%")
        id_generateTypstFile.m_addConfigToTypst("textsToPrint",id_WordsListModel.m_saveToTypst())
        id_generateTypstFile.m_addConfigToTypst(id_FontSettingTableModel) //FontSettingTableModel generate its own config
        var generateResult =id_generateTypstFile.m_generateTypstFile(pdfPath)

        signal_pdfGenerated(generateResult)
    }

}
