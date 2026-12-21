import QtQuick 2.0
import Sailfish.Silica 1.0
import nemishkor.MovieSailor 1.0

Button {
    icon.source: "image://theme/icon-m-media?"
                 + (parent.highlighted ? Theme.highlightColor : Theme.primaryColor)
    enabled: watchlistRequestInfo.state !== 1
    text: watchlistRequestInfo.state
          === 1 ? qsTr("...") : (movie.watchlist ? qsTr("In watchlist") : qsTr(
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
