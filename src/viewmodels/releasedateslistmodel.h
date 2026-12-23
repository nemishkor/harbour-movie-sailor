#ifndef RELEASEDATESLISTMODEL_H
#define RELEASEDATESLISTMODEL_H

#include <QAbstractListModel>
#include "src/models/releasedatelistitem.h"

class ReleaseDatesListModel : public QAbstractListModel
{
    Q_OBJECT

public:
    explicit ReleaseDatesListModel(QObject *parent = nullptr);
    int rowCount(const QModelIndex & = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role) const override;
    void add(const ReleaseDateListItem &item);
    void clear();

protected:
    enum ReleaseDateRoles {
        CertificationRole = Qt::UserRole + 1,
        ReleaseDateRole,
        NoteRole,
        TypeRole,
        DescriptorsRole,
    };
    QList<ReleaseDateListItem> items;
    QHash<int, QByteArray> roleNames() const override;
};

#endif // RELEASEDATESLISTMODEL_H
