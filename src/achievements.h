#ifndef ACHIEVEMENTS_H
#define ACHIEVEMENTS_H

#include <QObject>
#include <QStringList>
#include <QFile>
#include <QDebug>
#include <QTextStream>
#include <QStandardPaths>
#include <QCoreApplication>

class Achievements : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QStringList list READ getList NOTIFY listChanged)

public:
    explicit Achievements(QObject *parent = nullptr);

    const QStringList &getList() const;
    Q_INVOKABLE bool add(const QString &newAchievent);

private:
    QStringList list;
    QString path;

    void load();
    void save();

signals:
    void listChanged();

};

#endif // ACHIEVEMENTS_H
