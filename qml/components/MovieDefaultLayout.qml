import QtQuick 2.0
import Sailfish.Silica 1.0
import nemishkor.MovieSailor 1.0

Column {
    id: movieMainSection

    width: parent.width
    spacing: Theme.paddingMedium

    signal openFullscreenImageModal(int previewWidth, int previewHeight, int previewX, int previewY)

    PageHeader {
        id: pageTitle

        title: movie.title
        description: movie.title !== movie.originalTitle ? movie.originalTitle : ""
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

            Image {
                id: poster
                width: parent.width
                fillMode: Image.PreserveAspectFit
                source: movie.posterPreviewUrl

                BusyIndicator {
                    visible: parent.status === Image.Loading
                    running: true
                    size: BusyIndicatorSize.Small
                    anchors.centerIn: parent
                }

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

            Row {
                width: parent.width
                spacing: Theme.paddingMedium

                RatingCircle {
                    id: voteAvarageCircle

                    voteCount: movie.voteCount
                    voteAvarage: movie.voteAvarage
                }

                Column {
                    anchors.verticalCenter: parent.verticalCenter

                    Label {
                        text: movie.voteCount > 0 ? movie.voteCount : ""
                    }

                    Label {
                        text: movie.voteCount > 0 ? (movie.voteCount
                                                     === 1 ? qsTr(
                                                                 "vote") : qsTr(
                                                                 "votes")) : qsTr(
                                                        "no\nvotes")
                        font.pixelSize: Theme.fontSizeSmall
                        color: Theme.secondaryColor
                    }
                }
            }
        }

        Column {
            id: info

            width: parent.width - leftSide.width - Theme.paddingMedium
            spacing: Theme.paddingMedium

            Row {
                spacing: Theme.paddingMedium
                width: parent.width

                IconButton {
                    width: parent.width / 3
                    icon.source: "image://theme/icon-m-website?"
                                 + (pressed ? Theme.highlightColor : Theme.primaryColor)
                    onClicked: linksModal.show = true
                }

                IconButton {
                    width: parent.width / 3
                    icon.source: "image://theme/icon-m-share?"
                                 + (pressed ? Theme.highlightColor : Theme.primaryColor)
                    onClicked: {
                        shareAction.resources = [{
                                                     "type": "text/x-url",
                                                     "linkTitle": movie.title,
                                                     "status": "https://www.themoviedb.org/movie/"
                                                               + movie.id
                                                 }]
                        shareAction.trigger()
                    }
                }

                IconButton {
                    width: parent.width / 3
                    enabled: favoriteRequestInfo.state !== 1
                    icon.source: "image://theme/"
                                 + (movie.favorite ? "icon-m-favorite-selected" : "icon-m-favorite")
                                 + "?" + (pressed ? Theme.highlightColor : Theme.primaryColor)
                    onClicked: {
                        if (favoriteRequestInfo.state === 1)
                            return
                        if (App.account.id === 0) {
                            loginModal.show = true
                        } else {
                            root.service.toggleFavorite()
                        }
                    }

                    BusyIndicator {
                        visible: favoriteRequestInfo.state === 1
                        running: true
                        size: BusyIndicatorSize.Small
                        anchors.centerIn: parent
                    }
                }
            }

            Button {
                width: parent.width
                icon.source: "image://theme/"
                             + (movie.rating > 0 ? "icon-m-like" : "icon-m-outline-like") + "?"
                             + (pressed ? Theme.highlightColor : Theme.primaryColor)
                enabled: ratingRequestInfo.state !== 1
                         || removeRatingRequestInfo.state !== 1
                text: movie.rating > 0 ? (qsTr("Rated" + " " + movie.rating + ".0")) : qsTr(
                                             "Rate")
                backgroundColor: movie.rating > 0 ? Theme.rgba(
                                                        Theme.highlightColor,
                                                        Theme.opacityFaint) : Theme.rgba(
                                                        Theme.primaryColor,
                                                        Theme.opacityFaint)
                onClicked: {
                    if (ratingRequestInfo.state === 1
                            || removeRatingRequestInfo.state === 1)
                        return
                    if (App.account.id === 0) {
                        loginModal.show = true
                    } else {
                        ratingModal.show = true
                    }
                }

                BusyIndicator {
                    visible: ratingRequestInfo.state === 1
                             || removeRatingRequestInfo.state === 1
                    running: true
                    size: BusyIndicatorSize.Small
                    anchors.centerIn: parent
                }
            }

            Label {
                visible: ratingRequestInfo.state === 3
                text: qsTr("Error: ") + ratingRequestInfo.error
            }

            Label {
                visible: removeRatingRequestInfo.state === 3
                text: qsTr("Error: ") + removeRatingRequestInfo.error
            }

            Button {
                width: parent.width
                icon.source: "image://theme/icon-m-media?"
                             + (parent.highlighted ? Theme.highlightColor : Theme.primaryColor)
                enabled: watchlistRequestInfo.state !== 1
                text: watchlistRequestInfo.state
                      === 1 ? qsTr(
                                  "...") : (movie.watchlist ? qsTr("In watchlist") : qsTr(
                                                                  "Add to watchlist"))
                backgroundColor: movie.watchlist ? Theme.rgba(
                                                       Theme.highlightColor,
                                                       Theme.opacityFaint) : Theme.rgba(
                                                       Theme.primaryColor,
                                                       Theme.opacityFaint)
                onClicked: {
                    if (watchlistRequestInfo.state === 1)
                        return
                    if (App.account.id === 0) {
                        loginModal.show = true
                    } else {
                        root.service.toggleWatchlist()
                    }
                }

                BusyIndicator {
                    visible: watchlistRequestInfo.state === 1
                    running: true
                    size: BusyIndicatorSize.Small
                    anchors.centerIn: parent
                }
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
