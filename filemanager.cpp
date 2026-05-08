#include "filemanager.h"
#include <QFile>
#include <QJsonObject>
#include <QJsonDocument>
#include <QJsonArray>
FileManager::FileManager() {
   // qDebug() << "hello FileManager";
}

Q_INVOKABLE bool FileManager::m_saveConfigToFile(QString filePath, QVariantMap config)
{
    QString  path = QUrl(filePath).toLocalFile();

    // 转换为 JSON
    QJsonObject jsonObj = QJsonObject::fromVariantMap(config);

    // 单独处理 fontSettings
    if (config.contains("fontSettings")) {
        QVariant fontSettingsVariant = config["fontSettings"];
        QVariantList fontSettingsList = fontSettingsVariant.toList();

        QJsonArray fontSettingsArray;
        for (const QVariant& item : fontSettingsList) {
            QVariantMap itemMap = item.toMap();
            QJsonObject itemObj = QJsonObject::fromVariantMap(itemMap);
            fontSettingsArray.append(itemObj);
        }

        jsonObj["fontSettings"] = fontSettingsArray;
    }

    QJsonDocument jsonDoc(jsonObj);
    // 写入文件
    QFile file(path);
    if (!file.open(QIODevice::WriteOnly | QIODevice::Text|QIODevice::Truncate)) {
        qWarning() << "Cannot open file for writing: " + file.errorString();
        return false;
    }
	QTextStream out(&file);
    out << jsonDoc.toJson(QJsonDocument::Indented);

    file.close();
    return true;
}

Q_INVOKABLE QVariantMap FileManager::m_loadConfigFromFile(QString filePath)
{
    QString  path = QUrl(filePath).toLocalFile();
	QFile file(path);
    if (!file.open(QIODevice::ReadOnly | QIODevice::Text)) {
        qWarning() << "Cannot open file for reading: " + file.errorString();
        return QVariantMap();
	}
	QByteArray fileData = file.readAll();
	file.close();
	QJsonDocument jsonDoc = QJsonDocument::fromJson(fileData);
    if (jsonDoc.isObject()) {
        QJsonObject jsonObj = jsonDoc.object();
        return jsonObj.toVariantMap();
	}
    return QVariantMap();
}


