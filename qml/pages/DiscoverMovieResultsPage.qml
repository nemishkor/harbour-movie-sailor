import QtQuick 2.0
import Sailfish.Silica 1.0
import nemishkor.MovieSailor 1.0
import "../components"

BasePage {
    id: page

    InteractionHintLabel {
        visible: App.discoverMovieService.initialized && App.discoverMovieService.model.count === 0
        anchors.bottom: parent.bottom
        opacity: 1.0
        Behavior on opacity { FadeAnimation {} }
        text: qsTr("No results. Please change the filters and try again.")
    }

    TouchInteractionHint {
        visible: App.discoverMovieService.initialized && App.discoverMovieService.model.count === 0
        interactionMode: TouchInteraction.Swipe
        direction: TouchInteraction.Right
        loops: Animation.Infinite
    }

    FullPageRequestProgress { requestInfo: discoverMovieRequestInfo }

    SilicaListView {
        id: listView

        anchors.fill: parent
        model: App.discoverMovieService.model
        visible: App.discoverMovieService.initialized && App.discoverMovieService.model.count > 0
        quickScroll: false

        header: DiscoverPageHeader { title: qsTr("Movies") }

        delegate: MoviesListItem {
            backdropPath: model.backdropPath
            imagePath: model.imagePath
            name: model.name
            originalName: model.originalName
            overview: model.overview
            releaseYear: model.releaseYear
            adult: model.adult
            voteAvarage: model.voteAvarage
            voteCount: model.voteCount
            genres: model.genres
            onClicked: {
                var params = {
                    movieId: model.id,
                    backdropPath: model.backdropPath,
                    genres: model.genres,
                    originalTitle: model.originalName,
                    overview: model.overview,
                    posterPath: model.imagePath,
                    title: model.name,
                    voteAvarage: model.voteAvarage,
                    voteCount: model.voteCount
                }
                pageStack.animatorPush("./MoviePage.qml", params)
            }
        }

        PushUpMenu{
            visible: App.discoverMovieService.form.page < App.discoverMovieService.model.totalPages
            MenuItem {
                text: qsTr("Load more")

                onClicked: {
                    App.discoverMovieService.form.page = App.discoverMovieService.form.page + 1
                    App.discoverMovieService.search()
                }
            }
        }

        ScrollDecorator { flickable: listView; color: Theme.primaryColor }
    }
}
