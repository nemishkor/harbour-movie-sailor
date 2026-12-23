#include "releasedateslistmodel.h"

ReleaseDatesListModel::ReleaseDatesListModel(QObject *parent) : QAbstractListModel(parent)
{

}

int ReleaseDatesListModel::rowCount(const QModelIndex &) const
{
    return items.size();
}

QVariant ReleaseDatesListModel::data(const QModelIndex &index, int role) const
{
    if (index.row() < 0 || index.row() >= items.count())
        return QVariant();
    const ReleaseDateListItem &item = items[index.row()];
    if(role == CertificationRole)
        return item.certification;
    if(role == ReleaseDateRole)
        return item.releaseDate;
    if(role == NoteRole)
        return item.note;
    if(role == TypeRole)
        return item.type;
    if(role == DescriptorsRole)
        return item.descriptors.join(", ");
    return QVariant();
}

void ReleaseDatesListModel::add(const ReleaseDateListItem &item)
{
    beginInsertRows(QModelIndex(), rowCount(), rowCount());
    items.append(item);
    endInsertRows();
}

void ReleaseDatesListModel::clear()
{
    beginRemoveRows(QModelIndex(), 0, items.count() - 1);
    items.clear();
    endRemoveRows();
}

QHash<int, QByteArray> ReleaseDatesListModel::roleNames() const
{
    QHash<int, QByteArray> roles;
    roles[CertificationRole] = "certification";
    roles[ReleaseDateRole] = "releaseDate";
    roles[NoteRole] = "note";
    roles[TypeRole] = "type";
    roles[DescriptorsRole] = "descriptors";
    return roles;
}
