#include "settings.h"

Settings::Settings(System &system, QObject *parent) :
    QObject(parent)
{
    const QString settingsPath =
        QStandardPaths::writableLocation(QStandardPaths::AppConfigLocation)
        + "/" + QCoreApplication::applicationName() + ".conf";
    qDebug() << "Settings path" << settingsPath;
    settings = new QSettings(settingsPath, QSettings::NativeFormat);
    language = settings->value("language", system.getLanguage()).toString();
    qInfo() << "Settings: language" << language;
    sessionId = settings->value("sessionId", "").toString();
    qInfo() << "Settings: sessionId is empty:" << (sessionId.isEmpty() ? "yes" : "no");
    doNotShowRatingReminder = settings->value("doNotShowRatingReminder", false).toBool();
    viewedMediaHistoryEnabled = settings->value("viewedMediaHistoryEnabled", true).toBool();
    viewedMediaHistoryDaysLimit = settings->value("viewedMediaHistoryDaysLimit", 14).toUInt();
    mediaSearchHistoryEnabled = settings->value("mediaSearchHistoryEnabled", true).toBool();
    justWatchCustomCountryCode = settings->value("justWatchCustomCountryCode", "").toString();
    mediaLayout = static_cast<MediaLayouts>(settings->value("mediaLayout", 0).toInt());
    watchRegion = settings->value("watchRegion", "").toString();
    watchRegionLabel = settings->value("watchRegionLabel", "").toString();
    minimizeDockMenu = settings->value("minimizeDockMenu", true).toBool();
    minimizeDockToRight = settings->value("minimizeDockToRight", true).toBool();
}

const QString &Settings::getLanguage() const
{
    return language;
}

void Settings::setLanguage(const QString &newLanguage)
{
    qInfo() << "Settings: set language" << newLanguage;
    if (language == newLanguage)
        return;
    language = newLanguage;
    settings->setValue("language", language);
    emit languageChanged();
}

const QString &Settings::getSessionId() const
{
    return sessionId;
}

void Settings::setSessionId(const QString &newSessionId)
{
    qInfo() << "Settings: set new sessionId";
    if (sessionId == newSessionId)
        return;
    sessionId = newSessionId;
    settings->setValue("sessionId", sessionId);
    emit sessionIdChanged();
}

bool Settings::getDoNotShowRatingReminder() const
{
    return doNotShowRatingReminder;
}

void Settings::setDoNotShowRatingReminder(bool newDoNotShowRatingReminder)
{
    if (doNotShowRatingReminder == newDoNotShowRatingReminder)
        return;
    doNotShowRatingReminder = newDoNotShowRatingReminder;
    settings->setValue("doNotShowRatingReminder", doNotShowRatingReminder);
    emit doNotShowRatingReminderChanged();
}

bool Settings::getViewedMediaHistoryEnabled() const
{
    return viewedMediaHistoryEnabled;
}

void Settings::setViewedMediaHistoryEnabled(bool newVisitedPagesHistoryEnabled)
{
    if (viewedMediaHistoryEnabled == newVisitedPagesHistoryEnabled)
        return;
    viewedMediaHistoryEnabled = newVisitedPagesHistoryEnabled;
    settings->setValue("viewedMediaHistoryEnabled", viewedMediaHistoryEnabled);
    emit viewedMediaHistoryEnabledChanged();
}

quint8 Settings::getViewedMediaHistoryDaysLimit() const
{
    return viewedMediaHistoryDaysLimit;
}

void Settings::setViewedMediaHistoryDaysLimit(quint8 newVisitedPagesHistoryDaysLimit)
{
    if (viewedMediaHistoryDaysLimit == newVisitedPagesHistoryDaysLimit)
        return;
    viewedMediaHistoryDaysLimit = newVisitedPagesHistoryDaysLimit;
    settings->setValue("viewedMediaHistoryDaysLimit", viewedMediaHistoryDaysLimit);
    emit viewedMediaHistoryDaysLimitChanged();
}

bool Settings::getMediaSearchHistoryEnabled() const
{
    return mediaSearchHistoryEnabled;
}

void Settings::setMediaSearchHistoryEnabled(bool newMediaSearchHistoryEnabled)
{
    if (mediaSearchHistoryEnabled == newMediaSearchHistoryEnabled)
        return;
    mediaSearchHistoryEnabled = newMediaSearchHistoryEnabled;
    settings->setValue("mediaSearchHistoryEnabled", viewedMediaHistoryDaysLimit);
    emit mediaSearchHistoryEnabledChanged();
}

const QString &Settings::getJustWatchCustomCountryCode() const
{
    return justWatchCustomCountryCode;
}

void Settings::setJustWatchCustomCountryCode(const QString &newJustWatchCustomCountryCode)
{
    if (justWatchCustomCountryCode == newJustWatchCustomCountryCode)
        return;
    justWatchCustomCountryCode = newJustWatchCustomCountryCode;
    if (justWatchCustomCountryCode.length() != 2) {
        justWatchCustomCountryCode = "";
    }
    settings->setValue("justWatchCustomCountryCode", justWatchCustomCountryCode);
    emit justWatchCustomCountryCodeChanged();
}

Settings::MediaLayouts Settings::getMediaLayout() const
{
    return mediaLayout;
}

void Settings::setMediaLayout(MediaLayouts newMediaLayout)
{
    if (mediaLayout == newMediaLayout)
        return;
    mediaLayout = newMediaLayout;
    settings->setValue("mediaLayout", static_cast<std::underlying_type_t<MediaLayouts>>(mediaLayout));
    emit mediaLayoutChanged();
}

const QString &Settings::getWatchRegion() const
{
    return watchRegion;
}

void Settings::setWatchRegion(const QString &newWatchRegion)
{
    if (watchRegion == newWatchRegion)
        return;
    watchRegion = newWatchRegion;
    settings->setValue("watchRegion", watchRegion);
}

const QString &Settings::getWatchRegionLabel() const
{
    return watchRegionLabel;
}

void Settings::setWatchRegionLabel(const QString &newWatchRegionLabel)
{
    if (watchRegionLabel == newWatchRegionLabel)
        return;
    watchRegionLabel = newWatchRegionLabel;
    settings->setValue("watchRegionLabel", watchRegionLabel);
}

const QString &Settings::getCountryCode() const
{
    return countryCode;
}

void Settings::setCountryCode(const QString &newCountryCode)
{
    if (countryCode == newCountryCode)
        return;
    countryCode = newCountryCode;
    emit countryCodeChanged();
}

bool Settings::getMinimizeDockMenu() const
{
    return minimizeDockMenu;
}

void Settings::setMinimizeDockMenu(bool newMinimizeDockMenu)
{
    if (minimizeDockMenu == newMinimizeDockMenu)
        return;
    minimizeDockMenu = newMinimizeDockMenu;
    settings->setValue("minimizeDockMenu", minimizeDockMenu);
    emit minimizeDockMenuChanged();
}

bool Settings::getMinimizeDockToRight() const
{
    return minimizeDockToRight;
}

void Settings::setMinimizeDockToRight(bool newMinimizeDockToRight)
{
    if (minimizeDockToRight == newMinimizeDockToRight)
        return;
    minimizeDockToRight = newMinimizeDockToRight;
    settings->setValue("minimizeDockToRight", minimizeDockToRight);
    emit minimizeDockToRightChanged();
}

