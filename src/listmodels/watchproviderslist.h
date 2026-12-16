#ifndef WATCHPROVIDERSLIST_H
#define WATCHPROVIDERSLIST_H

#include <QAbstractListModel>

#include "src/models/watchproviderrecord.h"

class WatchProvidersList : public QAbstractListModel
{
    Q_OBJECT
    Q_PROPERTY(int count READ rowCount NOTIFY countChanged)

public:
    enum WatchProviderRoles {
        TypeRole = Qt::UserRole + 1,
        LogoPathRole,
        ProviderIdRole,
        ProviderNameRole,
        DisplayPrirityRole,
    };
    explicit WatchProvidersList(QObject *parent = nullptr);

    int rowCount(const QModelIndex & = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role) const override;

    void add(const WatchProviderRecord &item);

signals:
    void countChanged();

protected:
    QList<WatchProviderRecord> items;
    QHash<int, QByteArray> roleNames() const override;
};

#endif // WATCHPROVIDERSLIST_H
