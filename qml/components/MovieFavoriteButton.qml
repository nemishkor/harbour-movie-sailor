import QtQuick 2.0
import Sailfish.Silica 1.0
import nemishkor.MovieSailor 1.0

IconButton {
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
