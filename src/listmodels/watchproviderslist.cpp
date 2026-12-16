#include "watchproviderslist.h"

WatchProvidersList::WatchProvidersList(QObject *parent) : QAbstractListModel(parent)
{

}

int WatchProvidersList::rowCount(const QModelIndex &) const
{
    return items.size();
}

QVariant WatchProvidersList::data(const QModelIndex &index, int role) const
{
    if (index.row() < 0 || index.row() >= items.count())
        return QVariant();
    const WatchProviderRecord &item = items[index.row()];
    if(role == TypeRole)
        return item.getType();
    if(role == LogoPathRole)
        return item.getLogoPath();
    if(role == ProviderIdRole)
        return item.getProviderId();
    if(role == ProviderNameRole)
        return item.getProviderName();
    if(role == DisplayPrirityRole)
        return item.getDisplayPriority();
    return QVariant();
}

void WatchProvidersList::add(const WatchProviderRecord &item)
{
    beginInsertRows(QModelIndex(), rowCount(), rowCount());
    items.append(item);
    endInsertRows();
    emit countChanged();
}

QHash<int, QByteArray> WatchProvidersList::roleNames() const
{
    QHash<int, QByteArray> roles;
    roles[TypeRole] = "type";
    roles[LogoPathRole] = "logoPath";
    roles[ProviderNameRole] = "providerName";
    return roles;
}
