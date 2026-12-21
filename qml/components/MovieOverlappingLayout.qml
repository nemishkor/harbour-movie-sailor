import QtQuick 2.0
import Sailfish.Silica 1.0
import QtGraphicalEffects 1.0
import nemishkor.MovieSailor 1.0

Column {
    id: movieMainSection

    width: parent.width
    spacing: Theme.paddingMedium

    property double backdropRatio: 0.5625

    signal openFullscreenImageModal(int previewWidth, int previewHeight, int previewX, int previewY)

    Item {
        width: parent.width
        height: {
            return backdrop.height + Math.max(
                        poster.height - poster.overlapSize, movieInfo.height)
        }

        MediaBackdropImage {
            id: backdrop
            source: movie.backdropPath
            anchors.top: parent.top
            anchors.left: parent.left
            height: parent.width * movieMainSection.backdropRatio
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

        PageHeader {
            id: pageTitle

            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            title: movie.title
            description: movie.title !== movie.originalTitle ? movie.originalTitle : ""
            z: 2
        }

        Image {
            id: poster

            property int overlapSize: Theme.itemSizeMedium

            y: backdrop.height - overlapSize
            x: Theme.horizontalPageMargin
            z: 2
            width: parent.width / 2 - x
            height: width * 3 / 2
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
                    movieMainSection.openFullscreenImageModal(poster.width,
                                                              poster.height,
                                                              poster.x,
                                                              poster.y)
                }
            }
        }

        Row {
            anchors.left: poster.right
            anchors.leftMargin: Theme.paddingMedium
            anchors.bottom: backdrop.bottom
            width: backdrop.width / 4
            spacing: Theme.paddingSmall
            z: 3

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
                    text: movie.voteCount > 0 ? (movie.voteCount === 1 ? qsTr("vote") : qsTr(
                                                                             "votes")) : qsTr(
                                                    "no\nvotes")
                    font.pixelSize: Theme.fontSizeSmall
                    color: Theme.secondaryColor
                }
            }
        }

        Item {
            id: linksShareButtons
            anchors.right: backdrop.right
            anchors.bottom: backdrop.bottom
            anchors.bottomMargin: Theme.paddingSmall
            width: backdrop.width / 4
            height: Theme.iconSizeMedium
            z: 2

            IconButton {
                width: Theme.iconSizeMedium
                x: parent.width / 4 - width / 2
                anchors.bottom: parent.bottom
                icon.source: "image://theme/icon-m-website?"
                             + (pressed ? Theme.highlightColor : Theme.primaryColor)
                onClicked: linksModal.show = true
            }

            IconButton {
                width: Theme.iconSizeMedium
                x: parent.width / 4 * 3 - width / 2
                anchors.bottom: parent.bottom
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
        }

        Column {
            id: movieInfo
            anchors.top: backdrop.bottom
            anchors.topMargin: Theme.paddingMedium
            anchors.right: backdrop.right
            anchors.rightMargin: Theme.horizontalPageMargin
            width: backdrop.width / 2 - Theme.horizontalPageMargin - Theme.paddingMedium
            spacing: Theme.paddingMedium

            Badges {
                items: movie.genres
            }

            Flow {
                spacing: Theme.paddingMedium
                width: parent.width

                Label {
                    text: movie.status
                }
                Label {
                    text: "•"
                    visible: movie.releaseDate
                }
                Label {
                    text: movie.releaseDate
                    visible: movie.releaseDate
                }
            }

            Label {
                text: movie.runtimeHours + qsTr(
                          "h") + " " + movie.runtimeMinutes + qsTr("m")
                visible: movie.runtimeHours && movie.runtimeMinutes
            }

            Flow {
                width: parent.width
                visible: movie.budget
                spacing: Theme.paddingSmall

                Label {
                    text: qsTr("Budget") + ":"
                    color: Theme.highlightColor
                    font.pixelSize: Theme.fontSizeSmall
                }

                Label {
                    text: movie.budget
                    color: Theme.secondaryHighlightColor
                    font.pixelSize: Theme.fontSizeSmall
                }
            }

            Flow {
                width: parent.width
                visible: movie.revenue
                spacing: Theme.paddingSmall

                Label {
                    text: qsTr("Revenue") + ":"
                    color: Theme.highlightColor
                    font.pixelSize: Theme.fontSizeSmall
                }

                Label {
                    text: movie.revenue
                    color: Theme.secondaryHighlightColor
                    font.pixelSize: Theme.fontSizeSmall
                }
            }

            Flow {
                width: parent.width
                visible: movie.originalLanguage
                spacing: Theme.paddingSmall

                Label {
                    text: qsTr("Language") + ":"
                    color: Theme.highlightColor
                    font.pixelSize: Theme.fontSizeSmall
                }
                Label {
                    text: movie.originalLanguage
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

        Button {
            id: ratingButton
            y: (favoriteButton.height - height) / 2
            width: (parent.width + Theme.horizontalPageMargin * 2) / 2
                   - Theme.horizontalPageMargin - parent.spacing - Theme.iconSizeMedium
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

        IconButton {
            id: favoriteButton
            width: Theme.iconSizeMedium
            enabled: favoriteRequestInfo.state !== 1
            icon.source: "image://theme/"
                         + (movie.favorite ? "icon-m-favorite-selected" : "icon-m-favorite") + "?"
                         + (pressed ? Theme.highlightColor : Theme.primaryColor)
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

        Button {
            y: (favoriteButton.height - height) / 2
            width: (parent.width + Theme.horizontalPageMargin * 2) / 2
                   - Theme.horizontalPageMargin - Theme.paddingMedium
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
