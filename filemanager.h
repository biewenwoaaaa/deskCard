#pragma once

#include <QQmlEngine>

class FileManager : public QObject
{   
    Q_OBJECT
    QML_ELEMENT
public:
    FileManager();
	Q_INVOKABLE bool m_saveConfigToFile(QString filePath, QVariantMap content);
	Q_INVOKABLE QVariantMap m_loadConfigFromFile(QString filePath);
  
};

