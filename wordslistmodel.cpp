#include "wordslistmodel.h"
#include <qregularexpression.h>

WordsListModel::WordsListModel(QObject *parent)
    : QAbstractListModel(parent)
{}

int WordsListModel::rowCount(const QModelIndex &parent) const
{
    // For list models only the root node (an invalid parent) should return the list's size. For all
    // other (valid) parents, rowCount() should return 0 so that it does not become a tree model.
    if (parent.isValid())
        return 0;

    // FIXME: Implement me!
    return m_data.size();
}

QVariant WordsListModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid())
        return QVariant();

    // FIXME: Implement me!
    if(role==Qt::DisplayRole){
        return m_data[index.row()];
    }
    return QVariant();
}

bool WordsListModel::setData(const QModelIndex &index, const QVariant &value, int role)
{
    if (data(index, role) != value) {
        // FIXME: Implement me!
        m_data[index.row()]=value.toString();
        emit dataChanged(index, index, {role});
        return true;
    }
    return false;
}

Qt::ItemFlags WordsListModel::flags(const QModelIndex &index) const
{
    if (!index.isValid())
        return Qt::NoItemFlags;

    return QAbstractItemModel::flags(index) | Qt::ItemIsEditable; // FIXME: Implement me!
}

bool WordsListModel::insertRows(int row, int count, const QModelIndex &parent)
{
    beginInsertRows(parent, row, row + count - 1);
    // FIXME: Implement me!
    for(int i=0;i<count;i++){
        m_data.append("");
    }
    endInsertRows();
    return true;
}

bool WordsListModel::removeRows(int row, int count, const QModelIndex &parent)
{
    beginRemoveRows(parent, row, row + count - 1);
    // FIXME: Implement me!
    for(int i=0;i<count;i++){
        m_data.pop_back();
    }
    endRemoveRows();
    return true;
}

QString WordsListModel::m_saveToTypst() const 
{
 
    int pages = 0;
    for (auto& row : m_data) {
        auto strList = row.split(QRegularExpression("[;；]"), Qt::SkipEmptyParts);
        pages = qMax(pages, strList.size());
    }

	QList<QStringList> pagesWithContent(pages);
    for (auto& row : m_data) {
        auto parts = row.split(QRegularExpression("[;；]"), Qt::SkipEmptyParts);

        for(int i=0;i<pages;++i){
            if (i < parts.size()) {
                pagesWithContent[i].append(parts[i]);
            }
            else{
                pagesWithContent[i].append("");
            }
		}
    }
    QStringList formatInRows;  
    for (auto& page : pagesWithContent) {
        QString rowEveryPage;
        for (auto& row : page) {
			rowEveryPage += QString("\"%1\",").arg(row);
        }
		formatInRows.append(QString("(%1),").arg(rowEveryPage));
    }
    auto result=formatInRows.join("");
    
    return QString("(%1)").arg(result);
}

Q_INVOKABLE QList<QString> WordsListModel::m_obtainWordsListForSaving() const
{
    return m_data;
}

Q_INVOKABLE void WordsListModel::m_loadWordsListFromlist(QList<QString> data)
{
	beginResetModel();
	m_data = data;
	endResetModel();
}
