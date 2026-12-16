#ifndef WATCHPROVIDERRECORD_H
#define WATCHPROVIDERRECORD_H

#include <QString>



class WatchProviderRecord
{
public:
    enum WatchProviderType {
        Flatrate = 0,
        Rent,
        Buy
    };

    WatchProviderRecord(WatchProviderType type, const QString& logoPath, int providerId, const QString& providerName, int displayPriority);

    WatchProviderType getType() const;
    const QString &getLogoPath() const;
    int getProviderId() const;
    const QString &getProviderName() const;
    int getDisplayPriority() const;

private:
    WatchProviderType type;
    QString logoPath;
    int providerId;
    QString providerName;
    int displayPriority;
};

#endif // WATCHPROVIDERRECORD_H
