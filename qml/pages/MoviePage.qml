import QtQuick 2.0
import Sailfish.Silica 1.0
import Sailfish.Share 1.0
import QtGraphicalEffects 1.0
import nemishkor.MovieSailor 1.0
import "../components"

BasePage {
    id: root

    property int movieId
    property string backdropPath
    property var genres
    property string originalTitle
    property string overview
    property string posterPath
    property string title
    property double voteAvarage
    property int voteCount
    property var service: App.movieService

    Movie {
        id: movie

        backdropPath: root.backdropPath
        genres: root.genres
        originalTitle: root.originalTitle
        overview: root.overview
        posterPath: root.posterPath
        title: root.title
        voteAvarage: root.voteAvarage
        voteCount: root.voteCount

        property string posterPreviewUrl: movie.posterPath === "" ? "" : (App.config.model.imagesSecureBaseUrl + App.config.model.posterSize + movie.posterPath)
        property string posterFullscreenUrl: movie.posterPath
                                             === "" ? "" : (App.config.model.imagesSecureBaseUrl
                                                            + "original" + movie.posterPath)

        Component.onCompleted: App.movieService.load(movie, root.movieId)
    }

    backNavigation: !linksModal.show && !loginModal.show && !ratingModal.show
                    && !fullscreenImageModal.active

    ShareAction {
        id: shareAction
        title: qsTrId("Share link")
        mimeType: "text/x-url"
    }

    FullPageRequestProgress {
        requestInfo: root.service.request
        z: 1
    }

    SilicaFlickable {
        id: flickable

        anchors.fill: parent
        contentHeight: column.height
        interactive: !fullscreenImageModal.active

        Column {
            id: column

            width: parent.width
            spacing: Theme.paddingMedium

            Loader {
                id: movieMainSectionLoader
                width: parent.width
                source: App.settings.mediaLayout === Settings.DEFAULT_MEDIA_LAYOUT ? "../components/MovieDefaultLayout.qml" : "../components/MovieOverlappingLayout.qml"
                onLoaded: {
                    item.openFullscreenImageModal.connect(
                                function (w, h, x, y) {
                                    fullscreenImageModal.previewWidth = w
                                    fullscreenImageModal.previewHeight = h
                                    fullscreenImageModal.previewX = x
                                    fullscreenImageModal.previewY = y - flickable.contentY
                                    fullscreenImageModal.show()
                                })
                }
            }

            Item {
                width: parent.width
                height: Theme.paddingMedium
            }

            Label {
                visible: movie.tagline !== ""
                width: parent.width - 2 * Theme.horizontalPageMargin
                x: Theme.horizontalPageMargin
                text: movie.tagline
                font.pixelSize: Theme.fontSizeLarge
                color: Theme.secondaryColor
                wrapMode: "WordWrap"
                font.italic: true
            }

            Label {
                width: parent.width - 2 * Theme.horizontalPageMargin
                x: Theme.horizontalPageMargin
                text: movie.overview
                wrapMode: "WordWrap"
            }

            SectionHeader {
                text: qsTr("Cast")
                visible: movie.credits.cast.count > 0
            }

            CastPreview {
                mediaName: movie.title
                model: movie.credits.cast
            }

            Button {
                anchors.horizontalCenter: parent.horizontalCenter
                text: qsTr("Full crew list")
                onClicked: {
                    var params = {
                        "pageDescription": '"' + movie.title + '"',
                        "model": movie.credits.crew
                    }
                    pageStack.animatorPush("./CrewPage.qml", params)
                }
            }

            Item {
                width: parent.width
                height: Math.max(
                            Theme.itemSizeHuge,
                            collectionContainer.height) + 2 * Theme.paddingMedium
                visible: movie.belongsToCollection.id !== 0

                BackdropBackgroundImage {
                    path: movie.belongsToCollection.backdropPath
                }

                Item {
                    id: collectionContainer

                    y: Theme.paddingMedium
                    x: Theme.horizontalPageMargin
                    width: parent.width - 2 * Theme.horizontalPageMargin
                    height: Math.max(collectionInfo.height,
                                     collectionPoster.height)

                    Image {
                        id: collectionPoster
                        clip: true
                        width: Math.max(parent.width / 3, sourceSize.width)
                        fillMode: Image.PreserveAspectFit
                        source: movie.belongsToCollection.posterPath
                                === "" ? "" : (App.config.model.imagesSecureBaseUrl
                                               + App.config.model.posterSize
                                               + movie.belongsToCollection.posterPath)

                        BusyIndicator {
                            visible: parent.status === Image.Loading
                            running: true
                            size: BusyIndicatorSize.Small
                            anchors.centerIn: parent
                        }
                    }

                    Column {
                        id: collectionInfo

                        x: collectionPoster.width + Theme.paddingMedium
                        width: parent.width - collectionPoster.width - Theme.paddingMedium
                        spacing: Theme.paddingMedium
                        anchors.verticalCenter: parent.verticalCenter

                        Label {
                            text: qsTr("Part of the") + " " + movie.belongsToCollection.name
                            color: Theme.highlightColor
                            font.pixelSize: Theme.fontSizeLarge
                            wrapMode: "WordWrap"
                            width: parent.width
                        }

                        Button {
                            text: qsTr("View the collection")
                        }
                    }
                }
            }

            ReleaseDatesList { model: movie.releaseDates }

            SectionHeader {
                text: qsTr("Videos")
                visible: movie.videos.count > 0
            }

            VideosPreview {
                id: videosPreview
                model: movie.videos
            }

            SectionHeader {
                text: qsTr("Where to watch") + "\n" + qsTr(
                          "Data provided by JustWatch")
                visible: movie.watchProviders.count > 0
            }

            Item {
                width: parent.width - 2 * Theme.horizontalPageMargin
                height: providersGridView.height
                x: Theme.horizontalPageMargin
                visible: movie.watchProviders.count > 0

                GridView {
                    id: providersGridView

                    width: parent.width
                    height: childrenRect.height
                    model: movie.watchProviders
                    cellWidth: parent.width / 2
                    cellHeight: Theme.itemSizeExtraLarge - Theme.paddingMedium
                    delegate: Item {
                        id: provider

                        width: providersGridView.cellWidth - Theme.paddingMedium
                        height: providersGridView.cellHeight - Theme.paddingMedium

                        Image {
                            id: providerLogo

                            source: App.config.model.imagesSecureBaseUrl
                                    + App.config.model.logoSize + model.logoPath
                            anchors.verticalCenter: parent.verticalCenter
                            anchors.left: parent.left
                            fillMode: Image.PreserveAspectFit
                            width: Theme.itemSizeExtraLarge - 2 * Theme.paddingMedium
                            height: width

                            BusyIndicator {
                                visible: providerLogo.status == Image.Loading
                                running: true
                                size: BusyIndicatorSize.Small
                                anchors.centerIn: parent
                            }
                        }

                        Column {
                            anchors {
                                left: providerLogo.right
                                leftMargin: Theme.paddingMedium
                                top: parent.top
                                bottom: parent.bottom
                            }

                            Label {
                                text: {
                                    if (model.type === 0) {
                                        return qsTr("Streaming")
                                    }
                                    if (model.type === 1) {
                                        return qsTr("Rent")
                                    }
                                    if (model.type === 2) {
                                        return qsTr("Buy")
                                    }
                                }

                                color: Theme.primaryColor
                            }

                            Label {
                                text: model.providerName
                                color: Theme.secondaryColor
                            }
                        }
                    }
                }
            }

            MediaProductionCompaniesList {
                model: movie.productionCompanies
            }
            MediaProductionCountries {
                model: movie.productionCountries
            }
            MediaSpokenLanguagesList {
                model: movie.spokenLanguages
            }

            SectionHeader {
                text: qsTr("Recommendations")
                visible: movie.recommendations.count > 0
            }

            MediaCompactList {
                model: movie.recommendations
            }

            SectionHeader {
                text: qsTr("Similar")
                visible: movie.similar.count > 0
            }

            MediaCompactList {
                model: movie.similar
            }

            SectionHeader {
                text: qsTr("Keywords")
            }

            Badges {
                items: movie.keywords
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
            }

            Label {
                width: parent.width - 2 * Theme.horizontalPageMargin
                x: Theme.horizontalPageMargin
                text: qsTr("id") + ": " + root.movieId
                font.pixelSize: Theme.fontSizeTiny
                color: Theme.secondaryColor
            }

            Item {
                width: parent.width
                height: Theme.paddingMedium
            }
        }
    }

    MediaLinksModal {
        id: linksModal

        tmdbId: movie.id
        imdbId: movie.imdbId
        homepage: movie.homepage
    }

    LoginModal {
        id: loginModal
    }

    RatingModal {
        id: ratingModal

        rating: movie.rating
        onClear: function () {
            root.service.removeRating()
        }
        onRate: function (value) {
            root.service.addRating(value)
        }
    }

    FullscreenImageModal {
        id: fullscreenImageModal

        previewUrl: movie.posterPreviewUrl
        fullscreenUrl: movie.posterFullscreenUrl
        previewWidth: 0
        previewHeight: 0
        previewX: 0
        previewY: 0
    }
}
