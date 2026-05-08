#ifndef FONTSETTINGSTABLEMODEL_H
#define FONTSETTINGSTABLEMODEL_H

#include <QtQmlIntegration/qqmlintegration.h>
#include <QAbstractTableModel>
#include <QColor>

class FontSettingsTableModel : public QAbstractTableModel
{
    Q_OBJECT
    QML_ELEMENT
public:
    explicit FontSettingsTableModel(QObject *parent = nullptr);

    // Basic functionality:
    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    int columnCount(const QModelIndex &parent = QModelIndex()) const override;

    QHash<int, QByteArray> roleNames() const override; 

    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;

    // Editable:
    bool setData(const QModelIndex &index, const QVariant &value, int role = Qt::EditRole) override;

    Qt::ItemFlags flags(const QModelIndex &index) const override;

    // Add data:
    bool insertRows(int row, int count, const QModelIndex &parent = QModelIndex()) override;
    
    // Remove data:
    bool removeRows(int row, int count, const QModelIndex &parent = QModelIndex()) override;

    QMap<QString,QString> m_saveToTypst() const;

	Q_INVOKABLE QList<QVariantMap> m_obtainFontSettingsForSaving() const;
	Q_INVOKABLE void m_loadFontSettingsFromList(const QList<QVariantMap>& storedData);
private:
    class FontSetting{
    public:
        int fontSize;
        QColor fontColor;
        int fontStroke;
        float lineXPos;
        float lineYPos;
    };

    // Sample data storage
    QList<FontSetting> m_data;
    enum class ENUM_FontSettingsRoles {
        FontSizeRole = Qt::UserRole + 1,
        FontColorRole,
        FontStrokeRole,
        LineXPosRole,
        LineYPosRole
    };
};

#endif // FONTSETTINGSTABLEMODEL_H
