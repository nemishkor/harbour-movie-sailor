#include "releasedatelistitem.h"

ReleaseDateListItem::ReleaseDateListItem(
        const QString &certification,
        const QString &releaseDate,
        const QString &note,
        ReleaseDate::Type type,
        const QStringList &descriptors):
    certification(certification),
    releaseDate(releaseDate),
    note(note),
    type(type),
    descriptors(descriptors)
{

}
