#include "fontsettingstablemodel.h"

FontSettingsTableModel::FontSettingsTableModel(QObject *parent)
    : QAbstractTableModel(parent)
{
}

int FontSettingsTableModel::rowCount(const QModelIndex &parent) const
{
    if (parent.isValid())
        return 0;

    // FIXME: Implement me!
    return m_data.count();
}

int FontSettingsTableModel::columnCount(const QModelIndex &parent) const
{
    if (parent.isValid())
        return 0;

    // FIXME: Implement me!
    return 5; // Assuming 5 columns for the 5 font settings
}

QHash<int, QByteArray> FontSettingsTableModel::roleNames() const
{
    QHash<int, QByteArray> roles;
    roles[Qt::DisplayRole]="display";
    roles[static_cast<int>(ENUM_FontSettingsRoles::FontSizeRole)] = "fontSize";
    roles[static_cast<int>(ENUM_FontSettingsRoles::FontColorRole)] = "fontColor";
    roles[static_cast<int>(ENUM_FontSettingsRoles::FontStrokeRole)] = "fontStroke";
    roles[static_cast<int>(ENUM_FontSettingsRoles::LineXPosRole)] = "lineXPos";
    roles[static_cast<int>(ENUM_FontSettingsRoles::LineYPosRole)] = "lineYPos";
    return roles;
}

QVariant FontSettingsTableModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid())
        return QVariant();

    // FIXME: Implement me!
    ENUM_FontSettingsRoles roleEnum = static_cast<ENUM_FontSettingsRoles>(role);
    switch (roleEnum)
    {
    case ENUM_FontSettingsRoles::FontSizeRole:
        return m_data[index.row()].fontSize;
    case ENUM_FontSettingsRoles::FontColorRole:
        return m_data[index.row()].fontColor;
    case ENUM_FontSettingsRoles::FontStrokeRole:
        return m_data[index.row()].fontStroke; 
    case ENUM_FontSettingsRoles::LineXPosRole:
        return m_data[index.row()].lineXPos;
    case ENUM_FontSettingsRoles::LineYPosRole:
        return m_data[index.row()].lineYPos;

    default:
        break;
    }

    return QVariant();
}

bool FontSettingsTableModel::setData(const QModelIndex &index, const QVariant &value, int role)
{
    if (data(index, role) != value)
    {
        // FIXME: Implement me!
        ENUM_FontSettingsRoles roleEnum = static_cast<ENUM_FontSettingsRoles>(role);
        switch (roleEnum)
        {
        case ENUM_FontSettingsRoles::FontSizeRole:
            m_data[index.row()].fontSize = value.toInt();
            break;
        case ENUM_FontSettingsRoles::FontColorRole:
            m_data[index.row()].fontColor = value.value<QColor>();
            break;
        case ENUM_FontSettingsRoles::FontStrokeRole:
            m_data[index.row()].fontStroke = value.toInt();
            break;
        case ENUM_FontSettingsRoles::LineXPosRole:
            m_data[index.row()].lineXPos = value.toFloat();
            break;
        case ENUM_FontSettingsRoles::LineYPosRole:
            m_data[index.row()].lineYPos = value.toFloat();
            break;
        default:
            return false;
        }

        emit dataChanged(index, index, {role});
        return true;
    }
    return false;
}

Qt::ItemFlags FontSettingsTableModel::flags(const QModelIndex &index) const
{
    if (!index.isValid())
        return Qt::NoItemFlags;

    return QAbstractItemModel::flags(index) | Qt::ItemIsEditable; // FIXME: Implement me!
}

bool FontSettingsTableModel::insertRows(int row, int count, const QModelIndex &parent)
{
    beginInsertRows(parent, row, row + count - 1);
    // FIXME: Implement me!
    for(int i=0;i<count;++i){
        FontSetting setting;
        setting.fontSize = 100; // default size
        setting.fontColor = QColor(Qt::black); // default color
        setting.fontStroke = 0; // default stroke
        setting.lineXPos = 0.0f; // default X position
        setting.lineYPos = 0.0f; // default Y position
        m_data.append(setting);
    }
    endInsertRows();
    return true;
}

bool FontSettingsTableModel::removeRows(int row, int count, const QModelIndex &parent)
{
    beginRemoveRows(parent, row, row + count - 1);
    // FIXME: Implement me!
    for(int i=0;i<count;i++){
         m_data.pop_back(); // Simplified for demonstration; should remove specific rows
    }
    endRemoveRows();
    return true;
}

QMap<QString, QString>  FontSettingsTableModel::m_saveToTypst() const
{
    QMap<QString, QString>  result;
	QStringList role = { "fontSize","fontColor","fontStrokeThickness","lineXPos","lineYPos" };
    
    for(int i=0;i<m_data.size();++i){
        result["fontSize"] += QString("%1,").arg(m_data[i].fontSize);
		result["fontColor"] += QString("rgb(\"%1\"),").arg(m_data[i].fontColor.name().remove('#'));//remove fontColor name former #
		result["fontStrokeThickness"] += QString("%1,").arg(m_data[i].fontStroke); 
		result["lineXPos"] += QString("%1,").arg(m_data[i].lineXPos);
        result["lineYPos"] += QString("%1,").arg(m_data[i].lineYPos);
    }
    for(auto& key : role){
        result[key] = QString("(%1)").arg(result[key]);
	}
   
    return result;
}

Q_INVOKABLE QList<QVariantMap> FontSettingsTableModel::m_obtainFontSettingsForSaving() const
{
    QList<QVariantMap>  result;
    for(const auto& setting : m_data){
        QVariantMap map;
        map["fontSize"]=setting.fontSize;
        map["fontColor"]=setting.fontColor;
        map["fontStroke"]=setting.fontStroke;
        map["lineXPos"]=setting.lineXPos;
        map["lineYPos"]=setting.lineYPos;
        result.append(map);
	}
	return result;
}

Q_INVOKABLE void FontSettingsTableModel::m_loadFontSettingsFromList(const QList<QVariantMap>& storedData)
{
	beginResetModel();
	m_data.clear();
    for(const auto& map : storedData){
        FontSetting setting;
        setting.fontSize = map["fontSize"].toInt();
        setting.fontColor = map["fontColor"].value<QColor>();
        setting.fontStroke = map["fontStroke"].toInt();
        setting.lineXPos = map["lineXPos"].toFloat();
        setting.lineYPos = map["lineYPos"].toFloat();
        m_data.append(setting);
	}
	endResetModel();

    
}

