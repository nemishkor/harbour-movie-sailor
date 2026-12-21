import QtQuick 2.0
import Sailfish.Silica 1.0
import nemishkor.MovieSailor 1.0

Button {
    property int requestState: 1
    property bool isInWatchlist: false

    icon.source: "image://theme/icon-m-media?"
                 + (parent.highlighted ? Theme.highlightColor : Theme.primaryColor)
    enabled: requestState !== 1
    text: requestState === 1 ? qsTr(
                                   "...") : (isInWatchlist ? qsTr("In watchlist") : qsTr(
                                                                 "Add to watchlist"))
    backgroundColor: isInWatchlist ? Theme.rgba(
                                         Theme.highlightColor,
                                         Theme.opacityFaint) : Theme.rgba(
                                         Theme.primaryColor, Theme.opacityFaint)
    onClicked: {
        if (requestState === 1)
            return
        if (App.account.id === 0) {
            loginModal.show = true
        } else {
            root.service.toggleWatchlist()
        }
    }

    BusyIndicator {
        visible: requestState === 1
        running: true
        size: BusyIndicatorSize.Small
        anchors.centerIn: parent
    }
}
