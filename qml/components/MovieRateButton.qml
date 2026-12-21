import QtQuick 2.0
import Sailfish.Silica 1.0
import nemishkor.MovieSailor 1.0

Button {
    icon.source: "image://theme/" + (movie.rating > 0 ? "icon-m-like" : "icon-m-outline-like")
                 + "?" + (pressed ? Theme.highlightColor : Theme.primaryColor)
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
