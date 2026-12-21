import QtQuick 2.0
import Sailfish.Silica 1.0
import QtGraphicalEffects 1.0
import nemishkor.MovieSailor 1.0

Column {
    id: tvMainSection

    width: parent.width
    spacing: Theme.paddingMedium

    property double backdropRatio: 0.5625

    signal openFullscreenImageModal(int previewWidth, int previewHeight, int previewX, int previewY)

    Item {
        width: parent.width
        height: {
            return backdrop.height + Math.max(
                        poster.height - poster.overlapSize, tvInfo.height)
        }

        MediaBackdropImage {
            id: backdrop
            source: tv.backdropPath
            anchors.top: parent.top
            anchors.left: parent.left
            height: parent.width * tvMainSection.backdropRatio
        }

        LinearGradient {
            z: 1
            anchors.top: pageTitle.top
            anchors.left: pageTitle.left
            anchors.right: pageTitle.right
            height: pageTitle.height + Theme.itemSizeMedium
            start: Qt.point(0, 0)
            end: Qt.point(0, height)
            gradient: Gradient {
                GradientStop {
                    position: 0.1
                    color: Theme.colorScheme === Theme.DarkOnLight ? "#88FFFFFF" : "#FF000000"
                }
                GradientStop {
                    position: 1.0
                    color: "#00FFFFFF"
                }
            }
        }

        LinearGradient {
            z: 1
            anchors.bottom: backdrop.bottom
            anchors.left: backdrop.left
            anchors.right: backdrop.right
            height: linksShareButtons.height + Theme.itemSizeSmall
            start: Qt.point(0, 0)
            end: Qt.point(0, height)
            gradient: Gradient {
                GradientStop {
                    position: 0.1
                    color: "#00FFFFFF"
                }
                GradientStop {
                    position: 1.0
                    color: Theme.colorScheme === Theme.DarkOnLight ? "#88FFFFFF" : "#FF000000"
                }
            }
        }

        TvPageHeader {
            id: pageTitle
            z: 2
        }

        MoviePoster {
            id: poster

            property int overlapSize: Theme.itemSizeMedium

            y: backdrop.height - overlapSize
            x: Theme.horizontalPageMargin
            z: 2
            width: parent.width / 2 - x
            height: width * 3 / 2
            source: tv.posterPath === "" ? "" : (App.config.model.imagesSecureBaseUrl
                                                 + App.config.model.posterSize + tv.posterPath)

            MouseArea {
                anchors.fill: parent
                onClicked: {
                    tvMainSection.openFullscreenImageModal(poster.width,
                                                           poster.height,
                                                           poster.x, poster.y)
                }
            }
        }

        MovieRating {
            anchors.left: poster.right
            anchors.leftMargin: Theme.paddingMedium
            anchors.bottom: backdrop.bottom
            width: backdrop.width / 4
            spacing: Theme.paddingSmall
            z: 3
            voteCount: tv.voteCount
            voteAvarage: tv.voteAvarage
        }

        Item {
            id: linksShareButtons
            anchors.right: backdrop.right
            anchors.bottom: backdrop.bottom
            anchors.bottomMargin: Theme.paddingSmall
            width: backdrop.width / 4
            height: Theme.iconSizeMedium
            z: 2

            MovieLinksButton {
                width: Theme.iconSizeMedium
                x: parent.width / 4 - width / 2
                anchors.bottom: parent.bottom
            }

            MovieShareButton {
                width: Theme.iconSizeMedium
                x: parent.width / 4 * 3 - width / 2
                anchors.bottom: parent.bottom
                entityTitle: tv.name
                url: "https://www.themoviedb.org/tv/" + tv.id
            }
        }

        Column {
            id: tvInfo
            anchors.top: backdrop.bottom
            anchors.topMargin: Theme.paddingMedium
            anchors.right: backdrop.right
            anchors.rightMargin: Theme.horizontalPageMargin
            width: backdrop.width / 2 - Theme.horizontalPageMargin - Theme.paddingMedium
            spacing: Theme.paddingMedium

            Badges {
                items: tv.genres
            }

            Label {
                text: tv.status
                font.pixelSize: Theme.fontSizeSmall
            }

            Label {
                text: tv.numberOfSeasons + "S " + tv.numberOfEpisodes + "E"
                font.pixelSize: Theme.fontSizeSmall
            }

            Flow {
                spacing: Theme.paddingMedium
                width: parent.width

                Label {
                    text: tv.firstAirDate
                    font.pixelSize: Theme.fontSizeSmall
                }
                Label {
                    text: "•"
                    font.pixelSize: Theme.fontSizeSmall
                }
                Label {
                    text: tv.lastAirDate
                    font.pixelSize: Theme.fontSizeSmall
                }
            }

            Label {
                text: tv.episodeRunTimeHours + qsTr(
                          "h") + " " + tv.episodeRunTimeMinutes + qsTr("m")
                visible: tv.episodeRunTimeHours && tv.episodeRunTimeMinutes
                font.pixelSize: Theme.fontSizeSmall
            }

            Flow {
                width: parent.width
                visible: tv.type
                spacing: Theme.paddingSmall

                Label {
                    text: qsTr("Type") + ":"
                    color: Theme.highlightColor
                    font.pixelSize: Theme.fontSizeSmall
                }

                Label {
                    text: tv.type
                    color: Theme.secondaryHighlightColor
                    font.pixelSize: Theme.fontSizeSmall
                }
            }

            Flow {
                width: parent.width
                spacing: Theme.paddingSmall

                Label {
                    text: qsTr("Adult") + ":"
                    color: Theme.highlightColor
                    font.pixelSize: Theme.fontSizeSmall
                }

                Label {
                    text: tv.adult ? qsTr("Yes") : qsTr("no")
                    color: Theme.secondaryHighlightColor
                    font.pixelSize: Theme.fontSizeSmall
                }
            }

            Flow {
                width: parent.width
                spacing: Theme.paddingSmall

                Label {
                    text: qsTr("In production") + ":"
                    color: Theme.highlightColor
                    font.pixelSize: Theme.fontSizeSmall
                }
                Label {
                    text: tv.inProduction ? qsTr("Yes") : qsTr("no")
                    color: Theme.secondaryHighlightColor
                    font.pixelSize: Theme.fontSizeSmall
                }
            }

            Flow {
                width: parent.width
                visible: tv.originLanguage
                spacing: Theme.paddingSmall

                Label {
                    text: qsTr("Language") + ":"
                    color: Theme.highlightColor
                    font.pixelSize: Theme.fontSizeSmall
                }
                Label {
                    text: tv.originLanguage
                    color: Theme.secondaryHighlightColor
                    font.pixelSize: Theme.fontSizeSmall
                }
            }

            Flow {
                width: parent.width
                visible: tv.popularity
                spacing: Theme.paddingSmall

                Label {
                    text: qsTr("Popularity") + ":"
                    color: Theme.highlightColor
                    font.pixelSize: Theme.fontSizeSmall
                }
                Label {
                    text: tv.popularity
                    color: Theme.secondaryHighlightColor
                    font.pixelSize: Theme.fontSizeSmall
                }
            }
        }
    }

    Row {
        id: info

        x: Theme.horizontalPageMargin
        width: parent.width - x * 2
        spacing: Theme.paddingMedium

        MovieRateButton {
            id: ratingButton
            y: (favoriteButton.height - height) / 2
            width: (parent.width + Theme.horizontalPageMargin * 2) / 2
                   - Theme.horizontalPageMargin - parent.spacing - Theme.iconSizeMedium
            rating: tv.rating
            setRequestState: root.service.requestAddRating.state
            removeRequestState: root.service.requestRemoveRating.state
        }

        MovieFavoriteButton {
            id: favoriteButton
            width: Theme.iconSizeMedium
            requestState: root.service.requestFavorite.state
            isFavorite: tv.favorite
        }

        MovieWatchlistButton {
            y: (favoriteButton.height - height) / 2
            width: (parent.width + Theme.horizontalPageMargin * 2) / 2
                   - Theme.horizontalPageMargin - Theme.paddingMedium
            requestState: root.service.requestWatchlist.state
            isInWatchlist: tv.watchlist
        }
    }

    Label {
        visible: ratingRequestInfo.state === 3
        text: qsTr("Rate request error: ") + ratingRequestInfo.error
    }

    Label {
        visible: removeRatingRequestInfo.state === 3
        text: qsTr("Remove rating request error: ") + removeRatingRequestInfo.error
    }

    Label {
        visible: favoriteRequestInfo.state === 3
        text: qsTr("Favorite request error: ") + favoriteRequestInfo.error
    }

    Label {
        visible: ratingRequestInfo.state === 3
        text: qsTr("Watchlist request error: ") + ratingRequestInfo.error
    }
}
