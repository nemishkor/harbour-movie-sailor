import QtQuick 2.0
import Sailfish.Silica 1.0
import nemishkor.MovieSailor 1.0

Column {
    id: tvMainSection

    width: parent.width
    spacing: Theme.paddingMedium

    signal openFullscreenImageModal(int previewWidth, int previewHeight, int previewX, int previewY)

    TvPageHeader {}

    MediaBackdropImage {
        id: backdrop
        source: tv.backdropPath
    }

    Row {
        width: parent.width - 2 * Theme.horizontalPageMargin
        x: Theme.horizontalPageMargin
        height: Math.max(leftSide.height, rightSide.height)
        spacing: Theme.paddingMedium

        Column {
            id: leftSide

            width: Math.max(parent.width / 3, poster.sourceSize.width)
            spacing: Theme.paddingMedium

            MoviePoster {
                id: poster
                width: parent.width
                source: tv.posterPath === "" ? "" : (App.config.model.imagesSecureBaseUrl
                                                     + App.config.model.posterSize + tv.posterPath)

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        tvMainSection.openFullscreenImageModal(
                                    poster.width, poster.height,
                                    Theme.horizontalPageMargin,
                                    Theme.paddingMedium + pageTitle.height + backdrop.height
                                    + (backdrop.visible ? Theme.paddingMedium : 0))
                    }
                }
            }

            MovieRating {
                voteCount: tv.voteCount
                voteAvarage: tv.voteAvarage
            }
        }

        Column {
            id: rightSide

            width: parent.width - leftSide.width - Theme.paddingMedium
            spacing: Theme.paddingMedium

            Row {
                spacing: Theme.paddingMedium
                width: parent.width

                MovieLinksButton {
                    width: parent.width / 3
                }

                MovieShareButton {
                    width: parent.width / 3
                    entityTitle: tv.name
                    url: "https://www.themoviedb.org/tv/" + tv.id
                }

                MovieFavoriteButton {
                    width: parent.width / 3
                    requestState: root.service.requestFavorite.state
                    isFavorite: tv.favorite
                }
            }

            MovieRateButton {
                width: parent.width
                rating: tv.rating
                setRequestState: root.service.requestAddRating.state
                removeRequestState: root.service.requestRemoveRating.state
            }

            MovieWatchlistButton {
                width: parent.width
                requestState: root.service.requestWatchlist.state
                isInWatchlist: tv.watchlist
            }

            Badges {
                items: tv.genres
            }
        }
    }

    Item {
        width: parent.width
        height: Theme.paddingMedium
    }

    TwoMediaBlocks {
        firstLabel: qsTr("episode runtime")
        firstValue: tv.episodeRunTimeHours + qsTr(
                        "h") + " " + tv.episodeRunTimeMinutes + qsTr("m")
        secondLabel: qsTr("status")
        secondValue: tv.status
    }

    Item {
        width: parent.width
        height: Theme.paddingMedium
    }

    TwoMediaBlocks {
        firstLabel: tv.numberOfSeasons > 1 ? qsTr("seasons") : qsTr("season")
        firstValue: tv.numberOfSeasons
        secondLabel: tv.numberOfEpisodes > 1 ? qsTr("episodes") : qsTr(
                                                   "episode")
        secondValue: tv.numberOfEpisodes
    }

    Item {
        width: parent.width
        height: Theme.paddingMedium
    }

    TwoMediaBlocks {
        firstLabel: qsTr("first air date")
        firstValue: tv.firstAirDate
        secondLabel: qsTr("last air date")
        secondValue: tv.lastAirDate
    }

    Item {
        width: parent.width
        height: Theme.paddingMedium
    }

    KeyValue {
        width: parent.width - 2 * Theme.horizontalPageMargin
        x: Theme.horizontalPageMargin
        key: qsTr("Type")
        value: tv.type
    }

    KeyValue {
        width: parent.width - 2 * Theme.horizontalPageMargin
        x: Theme.horizontalPageMargin
        key: qsTr("Adult")
        value: tv.adult ? qsTr("Yes") : qsTr("no")
    }

    KeyValue {
        width: parent.width - 2 * Theme.horizontalPageMargin
        x: Theme.horizontalPageMargin
        key: qsTr("In production")
        value: tv.inProduction ? qsTr("Yes") : qsTr("no")
    }

    KeyValue {
        width: parent.width - 2 * Theme.horizontalPageMargin
        x: Theme.horizontalPageMargin
        key: qsTr("Origin language")
        value: tv.originLanguage
    }

    KeyValue {
        width: parent.width - 2 * Theme.horizontalPageMargin
        x: Theme.horizontalPageMargin
        key: qsTr("Popularity")
        value: tv.popularity
    }
}
