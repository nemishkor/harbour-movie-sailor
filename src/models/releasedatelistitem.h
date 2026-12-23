#ifndef RELEASEDATELISTITEM_H
#define RELEASEDATELISTITEM_H

#include <QString>
#include "src/models/releasedate.h"

class ReleaseDateListItem
{
public:
    ReleaseDateListItem(const QString &certification,
                const QString &releaseDate,
                const QString &note,
                ReleaseDate::Type type,
                const QStringList &descriptors);
    QString certification;
    QString releaseDate;
    QString note;
    ReleaseDate::Type type;
    QStringList descriptors;
};

#endif // RELEASEDATELISTITEM_H
