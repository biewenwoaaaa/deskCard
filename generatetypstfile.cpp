#include "generatetypstfile.h"
#include "fontsettingstablemodel.h"
#include <QFile>
#include <QFileInfo>
#include <QProcess>
GenerateTypstFile::GenerateTypstFile(QObject *parent)
    : QObject{parent}
{}

bool GenerateTypstFile::m_addConfigToTypst(QString key, QString value)
{
    m_allConfig.emplaceBack(key,value);
    return true;
}

bool GenerateTypstFile::m_addConfigToTypst(QObject *object)
{
    auto obj=qobject_cast<FontSettingsTableModel*>(object);
    if(obj!=nullptr){
        auto setting=obj->m_saveToTypst();
        for (auto [k,v]:setting.asKeyValueRange())
        {
			m_allConfig.emplaceBack(k, v);
        }
        return true;
    }
    return false;
}

QString GenerateTypstFile::m_generateTypstFile(QString pdfFilePath)
{
	auto pdfFilePath_local= QUrl(pdfFilePath).toLocalFile();
    QFileInfo info(pdfFilePath_local);
    QString typPath = info.absolutePath() + "/" + info.completeBaseName() + ".typ";

    QFile file(typPath);
    if (!file.open(QIODevice::WriteOnly | QIODevice::Text|QIODevice::Truncate)) {
        return "typst file cannot open and write" ;
        
    }

	//copy image file to the same path
    for (auto& [key, value] : m_allConfig) {
        if (key == "logo" && value != "none") {
			QFileInfo imageFile(QUrl(value).toLocalFile());
			QFile::copy(QUrl(value).toLocalFile(), info.absolutePath() + "/" + imageFile.fileName());
			value = QString("image(\"%1\")").arg(imageFile.fileName());
        }
    }

    QTextStream out(&file);

    for (auto& [key, value] : m_allConfig) {
		out << "#let " << key << " = " << value << "\n";
    }
    
    QFile templateFile("./desktopCard.typ");
    if (!templateFile.open(QIODevice::ReadOnly)) {
       return "template file cannot opened!";
       
    }
    QByteArray templateData = templateFile.readAll();
    out.flush(); // 确保已经写入的内容都输出到file
    file.write(templateData);

	//finish writing file
    file.close();
	templateFile.close();
    m_allConfig.clear();

    QProcess process;
    process.start("typst", QStringList()
        << "compile"
        << typPath    
        << pdfFilePath_local);

    if (process.waitForFinished(5000)) {  //江湖
        if (process.exitCode() == 0) {
            return "Success!";
        }
        else {
            return process.readAllStandardError();
        }
    }
    else {
        return "model missed!";
    }
}
