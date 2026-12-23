#include "movieservice.h"

MovieService::MovieService(Api &api, Settings *settings, Account *account, System &system, HistoryService &historyService, GenresListModel *genresListModel, QObject *parent) :
    QObject(parent),
    api(api),
    settings(settings),
    account(account),
    system(system),
    historyService(historyService),
    genresListModel(genresListModel),
    model(new Movie(this)),
    request(api.getRequestInfo(Api::LoadMovie))
{
    connect(&api, &Api::movieDone, this, &MovieService::apiRequestDone);
    connect(&api, &Api::favoriteDone, this, &MovieService::favoriteDone);
    connect(&api, &Api::toggleWatchlistDone, this, &MovieService::toggleWatchlistDone);
    connect(&api, &Api::addRatingDone, this, &MovieService::addRatingDone);
    connect(&api, &Api::removeRatingDone, this, &MovieService::removeRatingDone);
}

void MovieService::toggleFavorite()
{
    api.toggleFavorite(*model);
}

void MovieService::toggleWatchlist()
{
    api.toggleWatchlist(*model);
}

void MovieService::addRating(int rating)
{
    model->setRating(rating);
    api.addRating(*model, rating);
}

void MovieService::removeRating()
{
    model->setRating(0);
    api.removeRating(*model);
}

void MovieService::load(int id)
{
    model->setId(id);
    api.loadMovie(model->getId());
}

void MovieService::load(Movie *movie, int id)
{
    qDebug() << "MovieService: load from API";
    model = movie;
    connect(model, &QObject::destroyed, this, &MovieService::movieIsDestroyed);
    movie->setId(id);
    api.loadMovie(id);
}

Movie *MovieService::getModel() const
{
    return model;
}

RequestInfo *MovieService::getRequest() const
{
    return request;
}

void MovieService::apiRequestDone(const QByteArray &data)
{
    qDebug() << "MovieService: movie is loaded";

    QJsonObject obj = QJsonDocument::fromJson(data).object();

    model->setBackdropPath(obj["backdrop_path"].toString());

    qlonglong money = obj["budget"].toVariant().toLongLong();
    model->setBudget(money == 0 ? "?" : system.getLocale().toCurrencyString(money, "$"));

    QStringList genreNames;
    QJsonArray genreIds = obj["genres"].toArray();
    for (QJsonArray::const_iterator genresIt = genreIds.constBegin(); genresIt != genreIds.constEnd(); genresIt++) {
        genreNames.append((*genresIt).toObject()["name"].toString());
    }
    model->setGenres(genreNames);

    if (obj.contains("keywords")) {
        QStringList keywords;
        QJsonArray keywordsList = obj["keywords"].toObject()["keywords"].toArray();
        for (QJsonArray::const_iterator keywordsIt = keywordsList.constBegin(); keywordsIt != keywordsList.constEnd(); keywordsIt++) {
            keywords.append((*keywordsIt).toObject()["name"].toString());
//            qDebug() << "Add keyword" << keywords.last();
        }
        model->setKeywords(keywords);
    } else {
//        qDebug() << "obj does not contain keywords";
    }

    model->setOverview(obj["overview"].toString());
    model->setHomepage(obj["homepage"].toString());
    model->setImdbId(obj["imdb_id"].toString());
    model->setOriginalLanguage(obj["original_language"].toString());
    model->setReleaseDate(obj["release_date"].toString());
    money = obj["revenue"].toVariant().toLongLong();
    model->setRevenue(money == 0 ? "?" : system.getLocale().toCurrencyString(money, "$"));
    int runtime = obj["runtime"].toInt();
    model->setRuntimeHours((int) (runtime / 60));
    model->setRuntimeMinutes(runtime - model->getRuntimeHours() * 60);
    model->setStatus(obj["status"].toString());
    model->setTagline(obj["tagline"].toString());
    model->setVoteAvarage(obj["vote_average"].toDouble());
    model->setVoteCount(obj["vote_count"].toInt());

    if (obj["belongs_to_collection"].isObject()) {
        QJsonObject belongsToCollection = obj["belongs_to_collection"].toObject();
        model->getBelongsToCollection()->setId(belongsToCollection["id"].toInt());
        model->getBelongsToCollection()->setName(belongsToCollection["name"].toString());
        model->getBelongsToCollection()->setPosterPath(belongsToCollection["poster_path"].toString());
        model->getBelongsToCollection()->setBackdropPath(belongsToCollection["backdrop_path"].toString());
    }

    QJsonArray items;
    QJsonArray::const_iterator it;
    QJsonObject item;

    if (obj["production_companies"].isArray()) {
        qDebug() << "MovieService: set production companies";
        items = obj["production_companies"].toArray();
        for (it = items.constBegin(); it != items.constEnd(); it++) {
            item = it->toObject();
            model->getProductionCompanies()->add(Company(
                    item["id"].toInt(),
                    item["logo_path"].toString(),
                    item["name"].toString(),
                    item["origin_country"].toString()));
        }
    }

    if (obj["production_countries"].isArray()) {
        qDebug() << "MovieService: set production countries";
        items = obj["production_countries"].toArray();
        for (it = items.constBegin(); it != items.constEnd(); it++) {
            item = it->toObject();
            model->getProductionCountries()->add(CountryListItem(
                    item["iso_3166_1"].toString(),
                    item["name"].toString()));
        }
    }

    if (obj["spoken_languages"].isArray()) {
        qDebug() << "MovieService: set spoken languages";
        items = obj["spoken_languages"].toArray();
        for (it = items.constBegin(); it != items.constEnd(); it++) {
            item = it->toObject();
            QString name = item["name"].toString();
            QString englishName = item["english_name"].toString();
            if (englishName != name)
                name.append(" (" + englishName + ")");
            model->getSpokenLanguages()->add(LanguageListItem(item["iso_639_1"].toString(), name));
        }
    }

    if (obj.contains("account_states")) {
        qDebug() << "MovieService: set account states";
        item = obj["account_states"].toObject();
        model->setFavorite(item["favorite"].toBool());
        if (item["rated"].isObject()) {
            model->setRating((int)item["rated"].toObject()["value"].toVariant().toFloat());
        }
        model->setWatchlist(item["watchlist"].toBool());
    }

    qDebug() << "MovieService: set credits";
    if (obj.contains("credits")) {
        QJsonObject credits = obj["credits"].toObject();
        items = credits["cast"].toArray();
        for (it = items.constBegin(); it != items.constEnd(); it++) {
            item = it->toObject();
            model->getCredits()->getCast()->add(CastListItem(
                    item["id"].toInt(),
                    item["name"].toString(),
                    item["original_name"].toString(),
                    item["profile_path"].toString(),
                    item["character"].toString()));
        }

        QList<CrewListItem> crewList;

        items = credits["crew"].toArray();
        for (it = items.constBegin(); it != items.constEnd(); it++) {
            item = it->toObject();
            crewList.append(CrewListItem(
                                item["id"].toInt(),
                                item["name"].toString(),
                                item["original_name"].toString(),
                                item["profile_path"].toString(),
                                item["department"].toString(),
                                item["job"].toString()));
        }

        std::sort(crewList.begin(), crewList.end(), [](const CrewListItem &a, const CrewListItem &b)
        {
            return (a.getDepartment() + a.getName()) < (b.getDepartment() + b.getName());
        });

        for (int i = 0; i < crewList.count(); i++) {
            model->getCredits()->getCrew()->add(crewList.at(i));
        }
    }

    qDebug() << "MovieService: set videos";
    if (obj.contains("videos")) {
        items = obj["videos"].toObject()["results"].toArray();
        for (it = items.constBegin(); it != items.constEnd(); it++) {
            item = it->toObject();
            VideoListItem video;
            video.setKey(item["key"].toString());
            video.setName(item["name"].toString());
            video.setType(item["type"].toString());
            video.setSite(item["site"].toString());
            video.setOfficial(item["official"].toBool());
            model->getVideos()->add(video);
        }
    }

    qDebug() << "MovieService: set recommendations";
    if (obj.contains("recommendations")) {
        int recommendationsIndex = 1;
        int recommendationsLimit = 3;
        items = obj["recommendations"].toObject()["results"].toArray();
        for (it = items.constBegin(); it != items.constEnd(); it++) {
            if (recommendationsIndex > recommendationsLimit) {
                break;
            }
            item = it->toObject();
            model->getRecommendations()->add(genresListModel->getItems(), item, MediaListItem::MediaType::MovieType);

            recommendationsIndex++;
        }
    }

    qDebug() << "MovieService: set similar";
    if (obj.contains("similar")) {
        int similarIndex = 1;
        int similarLimit = 3;
        items = obj["similar"].toObject()["results"].toArray();
        for (it = items.constBegin(); it != items.constEnd(); it++) {
            if (similarIndex > similarLimit) {
                break;
            }
            item = it->toObject();
            model->getSimilar()->add(genresListModel->getItems(), item, MediaListItem::MediaType::MovieType);

            similarIndex++;
        }
    }

    QJsonArray::const_iterator watchIt;
    QJsonArray watchItems;
    QJsonObject watchItem;

    qDebug() << "MovieService: set watch providers";
    if (obj.contains("watch/providers")) {
        if (obj["watch/providers"].isObject()) {
            const QJsonObject watchProviders = obj["watch/providers"].toObject();
            if (watchProviders.contains("results")) {
                if (watchProviders["results"].isObject()) {
                    const QJsonObject watchProvidersResults = watchProviders["results"].toObject();
                    QString countryCode;
                    if (settings->getCountryCode().length() == 2) {
                        countryCode = settings->getCountryCode();
                    }
                    if (!settings->getJustWatchCustomCountryCode().isEmpty()) {
                        countryCode = settings->getJustWatchCustomCountryCode();
                    }
                    if (
                        !countryCode.isEmpty() &&
                        watchProvidersResults.contains(countryCode) &&
                        watchProvidersResults[countryCode].isObject()
                    ) {
                        const QJsonObject watch = watchProvidersResults[countryCode].toObject();
                        if (watch.contains("buy")) {
                            watchItems = watch["buy"].toArray();
                            for (watchIt = watchItems.constBegin(); watchIt != watchItems.constEnd(); watchIt++) {
                                watchItem = watchIt->toObject();
                                model->getWatchProviders()->add(
                                    WatchProviderRecord(
                                        WatchProviderRecord::Buy,
                                        watchItem["logo_path"].toString(),
                                        watchItem["provider_id"].toInt(),
                                        watchItem["provider_name"].toString(),
                                        watchItem["display_priority"].toInt()
                                    )
                                );
                            }
                        }
                        if (watch.contains("flatrate")) {
                            watchItems = watch["flatrate"].toArray();
                            for (watchIt = watchItems.constBegin(); watchIt != watchItems.constEnd(); watchIt++) {
                                watchItem = watchIt->toObject();
                                model->getWatchProviders()->add(
                                    WatchProviderRecord(
                                        WatchProviderRecord::Flatrate,
                                        watchItem["logo_path"].toString(),
                                        watchItem["provider_id"].toInt(),
                                        watchItem["provider_name"].toString(),
                                        watchItem["display_priority"].toInt()
                                    )
                                );
                            }
                        }
                        if (watch.contains("rent")) {
                            watchItems = watch["rent"].toArray();
                            for (watchIt = watchItems.constBegin(); watchIt != watchItems.constEnd(); watchIt++) {
                                watchItem = watchIt->toObject();
                                model->getWatchProviders()->add(
                                    WatchProviderRecord(
                                        WatchProviderRecord::Rent,
                                        watchItem["logo_path"].toString(),
                                        watchItem["provider_id"].toInt(),
                                        watchItem["provider_name"].toString(),
                                        watchItem["display_priority"].toInt()
                                    )
                                );
                            }
                        }
                    }
                } else {
                    qWarning() << "'watch/providers'.'results' is not an object";
                }
            } else {
                qWarning() << "'watch/providers' does not contain 'results' field";
            }
        } else {
            qWarning() << "'watch/providers' is not an object";
        }
    }

    qDebug() << "MovieService: set release dates";
    if (obj.contains("release_dates") && obj["release_dates"].isObject()) {
        const QJsonObject releaseDates = obj["release_dates"].toObject();
        if (releaseDates.contains("results") && releaseDates["results"].isArray()) {
            const QJsonArray releaseDatesResults = releaseDates["results"].toArray();
            const QString &countryCode = settings->getCountryCode();
            for (QJsonArray::const_iterator releaseDateResultIt = releaseDatesResults.constBegin(); releaseDateResultIt != releaseDatesResults.constEnd(); releaseDateResultIt++) {
                QJsonObject releasetDateResult = releaseDateResultIt->toObject();
                if (releasetDateResult["iso_3166_1"].toString() == countryCode) {
                    QJsonArray releaseDateResultDates = releasetDateResult["release_dates"].toArray();
                    for (QJsonArray::const_iterator releaseDateResultDatesIt = releaseDateResultDates.constBegin(); releaseDateResultDatesIt != releaseDateResultDates.constEnd(); releaseDateResultDatesIt++) {
                        QJsonObject releaseDateResultDate = releaseDateResultDatesIt->toObject();
                        QStringList descriptors;
                        QJsonArray descriptorsList = releaseDateResultDate["descriptors"].toArray();
                        for (QJsonArray::const_iterator descriptorsIt = descriptorsList.constBegin(); descriptorsIt != descriptorsList.constEnd(); descriptorsIt++) {
                            descriptors.append((*descriptorsIt).toString());
                        }
                        model->getReleaseDates()->add(
                            ReleaseDateListItem(
                                releaseDateResultDate["certification"].toString(),
                                releaseDateResultDate["release_date"].toString(),
                                releaseDateResultDate["note"].toString(),
                                ReleaseDate::Type::DIGITAL,
                                descriptors)
                        );
                    }
                    break;
                }
            }
        }
    }

    emit movieIsLoaded(model);
    historyService.add(MediaListItem::MovieType, obj["id"].toInt(), data);

    qDebug() << "MovieService: load from API - done";
}

void MovieService::favoriteDone(const QByteArray &data)
{
    qDebug() << "MovieService: favorite done";
    QJsonObject obj = QJsonDocument::fromJson(data).object();
    if (obj["success"].toBool()) {
        model->setFavorite(!model->getFavorite());
    }
}

void MovieService::toggleWatchlistDone(const QByteArray &data)
{
    qDebug() << "MovieService: toggle watchlist done";
    QJsonObject obj = QJsonDocument::fromJson(data).object();
    if (obj["success"].toBool()) {
        model->setWatchlist(!model->getWatchlist());
    }
}

void MovieService::addRatingDone(const QByteArray &data)
{
    qDebug() << data;
}

void MovieService::removeRatingDone(const QByteArray &data)
{
    qDebug() << data;
}
