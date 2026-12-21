import QtQuick 2.0
import Sailfish.Silica 1.0
import Sailfish.Share 1.0
import nemishkor.MovieSailor 1.0
import "../components"

BasePage {
    id: root

    property int tvId
    property string backdropPath
    property string originalName
    property string overview
    property string posterPath
    property string name
    property var service: tvService

    Tv {
        id: tv

        backdropPath: root.backdropPath
        originName: root.originalName
        overview: root.overview
        posterPath: root.posterPath
        name: root.name

        property string posterPreviewUrl: tv.posterPath === "" ? "" : (App.config.model.imagesSecureBaseUrl + App.config.model.posterSize + tv.posterPath)
        property string posterFullscreenUrl: tv.posterPath === "" ? "" : (App.config.model.imagesSecureBaseUrl + "original" + tv.posterPath)

        Component.onCompleted: tvService.load(tv, root.tvId)
    }

    backNavigation: !linksModal.show && !loginModal.show && !ratingModal.show
                    && !fullscreenImageModal.active

    ShareAction {
        id: shareAction
        title: qsTrId("Share link")
        mimeType: "text/x-url"
    }

    FullPageRequestProgress {
        requestInfo: tvService.request
        z: 1
    }

    SilicaFlickable {
        id: flickable

        anchors.fill: parent
        contentHeight: column.height

        Column {
            id: column

            width: parent.width
            spacing: Theme.paddingMedium

            Loader {
                id: tvMainSectionLoader
                width: parent.width
                source: App.settings.mediaLayout === Settings.DEFAULT_MEDIA_LAYOUT ? "../components/TvDefaultLayout.qml" : "../components/TvOverlappingLayout.qml"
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

            Label {
                visible: tv.tagline !== ""
                width: parent.width - 2 * Theme.horizontalPageMargin
                x: Theme.horizontalPageMargin
                text: tv.tagline
                font.pixelSize: Theme.fontSizeLarge
                color: Theme.secondaryColor
                wrapMode: "WordWrap"
                font.italic: true
            }

            Label {
                width: parent.width - 2 * Theme.horizontalPageMargin
                x: Theme.horizontalPageMargin
                text: tv.overview
                wrapMode: "WordWrap"
            }

            SectionHeader {
                text: qsTr("Cast")
                visible: tv.credits.cast.count > 0
            }

            CastPreview {
                id: castView
                mediaName: tv.name
                model: tv.credits.cast
            }

            Button {
                anchors.horizontalCenter: parent.horizontalCenter
                text: qsTr("Full crew list")
                onClicked: {
                    var params = {
                        "pageDescription": '"' + tv.name + '"',
                        "model": tv.credits.crew
                    }
                    pageStack.animatorPush("./CrewPage.qml", params)
                }
            }

            CreatedByList {
                model: tv.createdBy
            }

            SectionHeader {
                text: qsTr("Last episode")
                visible: tv.lastEpisodeOnAir.id !== 0
            }

            TvEpisode {
                episode: tv.lastEpisodeOnAir
            }

            SectionHeader {
                text: qsTr("Next episode")
                visible: tv.nextEpisodeOnAir.id !== 0
            }

            TvEpisode {
                episode: tv.nextEpisodeOnAir
            }

            SectionHeader {
                text: qsTr("Videos")
                visible: tv.videos.count > 0
            }

            VideosPreview {
                model: tv.videos
            }

            MediaProductionCompaniesList {
                model: tv.productionCompanies
            }
            MediaProductionCountries {
                model: tv.productionCountries
            }
            MediaSpokenLanguagesList {
                model: tv.spokenLanguages
            }

            SectionHeader {
                text: qsTr("Recommendations")
                visible: tv.recommendations.count > 0
            }

            MediaCompactList {
                model: tv.recommendations
            }

            SectionHeader {
                text: qsTr("Similar")
                visible: tv.similar.count > 0
            }

            MediaCompactList {
                model: tv.similar
            }

            Label {
                width: parent.width - 2 * Theme.horizontalPageMargin
                x: Theme.horizontalPageMargin
                text: qsTr("id") + ": " + tv.id
                font.pixelSize: Theme.fontSizeTiny
                color: Theme.secondaryColor
            }

            Spacer {}
        }
    }

    MediaLinksModal {
        id: linksModal

        type: "tv"
        tmdbId: tv.id
        imdbId: ""
        homepage: tv.homepage
    }

    LoginModal {
        id: loginModal
    }

    RatingModal {
        id: ratingModal

        rating: tv.rating
        onClear: function () {
            root.service.removeRating()
        }
        onRate: function (value) {
            root.service.addRating(value)
        }
    }

    FullscreenImageModal {
        id: fullscreenImageModal

        previewUrl: tv.posterPreviewUrl
        fullscreenUrl: tv.posterFullscreenUrl
        previewWidth: 0
        previewHeight: 0
        previewX: 0
        previewY: 0
    }
}
