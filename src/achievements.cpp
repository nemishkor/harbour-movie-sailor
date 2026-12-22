#include "achievements.h"

const QStringList &Achievements::getList() const
{
    return list;
}

bool Achievements::add(const QString &newAchievent)
{
    if (list.contains(newAchievent)) {
        return false;
    }
    list.prepend(newAchievent);
    save();
    emit listChanged();

    return true;
}

void Achievements::load()
{
    list.clear();
    qDebug() << "achievements path" << path;
    QFile file(path);
    if (!file.open(QIODevice::ReadOnly | QIODevice::Text)) {
        save();
        return;
    }

    QTextStream in(&file);
    while (!in.atEnd())
        list << in.readLine();
}

void Achievements::save()
{
    qDebug() << "save achievements path" << path;
    list.sort();
    QFile file(path);
    if (!file.open(QIODevice::WriteOnly | QIODevice::Text | QIODevice::Truncate))
        return;

    QTextStream out(&file);
    for (const QString &s : list)
        out << s << '\n';
}

Achievements::Achievements(QObject *parent) : QObject(parent)
{
    path = QStandardPaths::writableLocation(QStandardPaths::AppDataLocation) + "/achievements";
    load();
}
