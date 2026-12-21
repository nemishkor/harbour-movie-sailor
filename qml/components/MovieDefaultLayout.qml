import QtQuick 2.0
import Sailfish.Silica 1.0
import nemishkor.MovieSailor 1.0

Column {
    id: movieMainSection

    width: parent.width
    spacing: Theme.paddingMedium

    signal openFullscreenImageModal(int previewWidth, int previewHeight, int previewX, int previewY)

    MovieTitle {
        id: pageTitle
    }

    MediaBackdropImage {
        id: backdrop
        source: movie.backdropPath
    }

    Row {
        width: parent.width - 2 * Theme.horizontalPageMargin
        x: Theme.horizontalPageMargin
        height: Math.max(info.height, leftSide.height)
        spacing: Theme.paddingMedium

        Column {
            id: leftSide

            width: Math.max(parent.width / 3, poster.sourceSize.width)
            spacing: Theme.paddingMedium

            MoviePoster {
                id: poster
                width: parent.width

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        movieMainSection.openFullscreenImageModal(
                                    poster.width, poster.height,
                                    Theme.horizontalPageMargin,
                                    Theme.paddingMedium + pageTitle.height + backdrop.height
                                    + (backdrop.visible ? Theme.paddingMedium : 0))
                    }
                }
            }

            MovieRating {
                voteCount: movie.voteCount
                voteAvarage: movie.voteAvarage
            }
        }

        Column {
            id: info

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
                    entityTitle: movie.title
                    url: "https://www.themoviedb.org/movie/" + movie.id
                }

                MovieFavoriteButton {
                    width: parent.width / 3
                    requestState: favoriteRequestInfo.state
                    isFavorite: movie.favorite
                }
            }

            MovieRateButton {
                width: parent.width
                rating: movie.rating
                setRequestState: ratingRequestInfo.state
                removeRequestState: removeRatingRequestInfo.state
            }

            Label {
                visible: ratingRequestInfo.state === 3
                text: qsTr("Error: ") + ratingRequestInfo.error
            }

            Label {
                visible: removeRatingRequestInfo.state === 3
                text: qsTr("Error: ") + removeRatingRequestInfo.error
            }

            MovieWatchlistButton {
                width: parent.width
                requestState: watchlistRequestInfo.state
                isInWatchlist: movie.watchlist
            }

            Badges {
                items: movie.genres
            }
        }
    }

    Item {
        width: parent.width
        height: Theme.paddingMedium
    }

    TwoMediaBlocks {
        firstLabel: qsTr("runtime")
        firstValue: movie.runtimeHours + qsTr(
                        "h") + " " + movie.runtimeMinutes + qsTr("m")
        secondLabel: qsTr("status")
        secondValue: movie.status
    }

    Item {
        visible: moneyBlock.visible
        width: parent.width
        height: Theme.paddingMedium
    }

    TwoMediaBlocks {
        id: moneyBlock

        firstLabel: qsTr("budget")
        firstValue: movie.budget
        secondLabel: qsTr("revenue")
        secondValue: movie.revenue
    }

    Item {
        width: parent.width
        height: Theme.paddingMedium
    }

    TwoMediaBlocks {
        firstLabel: qsTr("release")
        firstValue: movie.releaseDate
        secondLabel: qsTr("language")
        secondValue: movie.originalLanguage
    }
}
