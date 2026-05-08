#ifndef GENERATETYPSTFILE_H
#define GENERATETYPSTFILE_H

#include <QObject>
#include <QQmlEngine>

class GenerateTypstFile : public QObject
{
    Q_OBJECT
    QML_ELEMENT
public:
    explicit GenerateTypstFile(QObject *parent = nullptr);
    Q_INVOKABLE bool m_addConfigToTypst(QString key, QString value);
    Q_INVOKABLE bool m_addConfigToTypst(QObject*);
    Q_INVOKABLE QString m_generateTypstFile(QString pdfFilePath);
signals:
private:
    QList<QPair<QString,QString>> m_allConfig;
};

#endif // GENERATETYPSTFILE_H
