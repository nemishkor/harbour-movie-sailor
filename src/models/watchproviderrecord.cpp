#include "watchproviderrecord.h"

WatchProviderRecord::WatchProviderRecord(
        WatchProviderType type,
        const QString& logoPath,
        int providerId,
        const QString& providerName,
        int displayPriority) :
    type(type),
    logoPath(logoPath),
    providerId(providerId),
    providerName(providerName),
    displayPriority(displayPriority)
{
    if (this->providerName == "Apple TV Store") {
        this->providerName = "Apple TV";
    }
}

const QString &WatchProviderRecord::getLogoPath() const
{
    return logoPath;
}

int WatchProviderRecord::getProviderId() const
{
    return providerId;
}

const QString &WatchProviderRecord::getProviderName() const
{
    return providerName;
}

int WatchProviderRecord::getDisplayPriority() const
{
    return displayPriority;
}

WatchProviderRecord::WatchProviderType WatchProviderRecord::getType() const
{
    return type;
}
