import QtQuick 2.0
import Sailfish.Silica 1.0
import nemishkor.MovieSailor 1.0

IconButton {
    property int requestState: 1
    property bool isFavorite: false

    enabled: requestState !== 1
    icon.source: "image://theme/" + (isFavorite ? "icon-m-favorite-selected" : "icon-m-favorite")
                 + "?" + (pressed ? Theme.highlightColor : Theme.primaryColor)
    onClicked: {
        if (requestState === 1)
            return
        if (App.account.id === 0) {
            loginModal.show = true
        } else {
            root.service.toggleFavorite()
        }
    }

    BusyIndicator {
        visible: requestState === 1
        running: true
        size: BusyIndicatorSize.Small
        anchors.centerIn: parent
    }
}
