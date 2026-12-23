#ifndef RELEASEDATE_H
#define RELEASEDATE_H

#include <QObject>

class ReleaseDate : public QObject
{
    Q_OBJECT

public:
    enum Type {
        UNKNOWN = 0,
        PREMIERE = 1,
        THEATRICAL_LIMITED = 2,
        THEATRICAL = 3,
        DIGITAL = 4,
        PHYSICAL = 5,
        TV = 6,
    };
    Q_ENUM(Type);

    ReleaseDate(QObject *parent = nullptr);
};

#endif // RELEASEDATE_H
