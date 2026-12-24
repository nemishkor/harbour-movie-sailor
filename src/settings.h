#ifndef SETTINGS_H
#define SETTINGS_H

#include <QDebug>
#include <QObject>
#include <QSettings>
#include <QCoreApplication>
#include <QStandardPaths>

#include "src/system.h"

class Settings : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QString language READ getLanguage WRITE setLanguage NOTIFY languageChanged)
    Q_PROPERTY(QString sessionId READ getSessionId WRITE setSessionId NOTIFY sessionIdChanged)
    Q_PROPERTY(bool doNotShowRatingReminder READ getDoNotShowRatingReminder WRITE setDoNotShowRatingReminder NOTIFY doNotShowRatingReminderChanged)
    Q_PROPERTY(bool viewedMediaHistoryEnabled READ getViewedMediaHistoryEnabled WRITE setViewedMediaHistoryEnabled NOTIFY viewedMediaHistoryEnabledChanged)
    Q_PROPERTY(quint8 viewedMediaHistoryDaysLimit READ getViewedMediaHistoryDaysLimit WRITE setViewedMediaHistoryDaysLimit NOTIFY viewedMediaHistoryDaysLimitChanged)
    Q_PROPERTY(bool mediaSearchHistoryEnabled READ getMediaSearchHistoryEnabled WRITE setMediaSearchHistoryEnabled NOTIFY mediaSearchHistoryEnabledChanged)
    Q_PROPERTY(QString justWatchCustomCountryCode READ getJustWatchCustomCountryCode WRITE setJustWatchCustomCountryCode NOTIFY justWatchCustomCountryCodeChanged)
    Q_PROPERTY(MediaLayouts mediaLayout READ getMediaLayout WRITE setMediaLayout NOTIFY mediaLayoutChanged)
    Q_PROPERTY(QString countryCode READ getCountryCode WRITE setCountryCode NOTIFY countryCodeChanged)
    Q_PROPERTY(bool minimizeDockMenu READ getMinimizeDockMenu WRITE setMinimizeDockMenu NOTIFY minimizeDockMenuChanged)
    Q_PROPERTY(bool minimizeDockToRight READ getMinimizeDockToRight WRITE setMinimizeDockToRight NOTIFY minimizeDockToRightChanged)

public:
    Settings(System &system, QObject *parent);

    enum MediaLayouts {
        DEFAULT_MEDIA_LAYOUT = 0,
        OVERLAPPING_MEDIA_LAYOUT,
    };
    Q_ENUM(MediaLayouts)

    const QString &getLanguage() const;
    void setLanguage(const QString &newLanguage);

    const QString &getSessionId() const;
    void setSessionId(const QString &newSessionId);

    bool getDoNotShowRatingReminder() const;
    void setDoNotShowRatingReminder(bool newDoNotShowRatingReminder);

    bool getVisitedPagesHistory() const;
    void setVisitedPagesHistory(bool newVisitedPagesHistory);

    bool getViewedMediaHistoryEnabled() const;
    void setViewedMediaHistoryEnabled(bool newVisitedPagesHistoryEnabled);

    quint8 getViewedMediaHistoryDaysLimit() const;
    void setViewedMediaHistoryDaysLimit(quint8 newVisitedPagesHistoryDaysLimit);

    bool getMediaSearchHistoryEnabled() const;
    void setMediaSearchHistoryEnabled(bool newMediaSearchHistoryEnabled);

    const QString &getJustWatchCustomCountryCode() const;
    void setJustWatchCustomCountryCode(const QString &newJustWatchCustomCountryCode);

    MediaLayouts getMediaLayout() const;
    void setMediaLayout(MediaLayouts newMediaLayout);

    const QString &getWatchRegion() const;
    void setWatchRegion(const QString &newWatchCountry);

    const QString &getWatchRegionLabel() const;
    void setWatchRegionLabel(const QString &newWatchRegionLabel);

    const QString &getCountryCode() const;
    void setCountryCode(const QString &newCountryCode);

    bool getMinimizeDockMenu() const;
    void setMinimizeDockMenu(bool newMinimizeDockMenu);

    bool getMinimizeDockToRight() const;
    void setMinimizeDockToRight(bool newMinimizeDockToRight);

private:
    QSettings *settings;
    QString language;
    QString countryCode; // System's or account's. Is used by API and services
    QString sessionId;
    bool doNotShowRatingReminder;
    bool viewedMediaHistoryEnabled;
    quint8 viewedMediaHistoryDaysLimit;
    bool mediaSearchHistoryEnabled;
    QString justWatchCustomCountryCode;
    MediaLayouts mediaLayout;
    QString watchRegion;
    QString watchRegionLabel;
    bool minimizeDockMenu;
    bool minimizeDockToRight;

signals:
    void languageChanged();
    void sessionIdChanged();
    void doNotShowRatingReminderChanged();
    void viewedMediaHistoryEnabledChanged();
    void viewedMediaHistoryDaysLimitChanged();
    void mediaSearchHistoryEnabledChanged();
    void justWatchCustomCountryCodeChanged();
    void mediaLayoutChanged();
    void countryCodeChanged();
    void minimizeDockMenuChanged();
    void minimizeDockToRightChanged();
};

#endif // SETTINGS_H
