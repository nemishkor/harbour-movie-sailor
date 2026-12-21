import QtQuick 2.0
import Sailfish.Silica 1.0
import nemishkor.MovieSailor 1.0

Button {
    property double rating: 0.0
    property int setRequestState: 1
    property int removeRequestState: 1

    icon.source: "image://theme/" + (rating > 0 ? "icon-m-like" : "icon-m-outline-like")
                 + "?" + (pressed ? Theme.highlightColor : Theme.primaryColor)
    enabled: setRequestState !== 1 || removeRequestState !== 1
    text: rating > 0 ? (qsTr("Rated" + " " + rating + ".0")) : qsTr("Rate")
    backgroundColor: rating > 0 ? Theme.rgba(Theme.highlightColor,
                                             Theme.opacityFaint) : Theme.rgba(
                                      Theme.primaryColor, Theme.opacityFaint)
    onClicked: {
        if (setRequestState === 1 || removeRequestState === 1)
            return
        if (App.account.id === 0) {
            loginModal.show = true
        } else {
            ratingModal.show = true
        }
    }

    BusyIndicator {
        visible: setRequestState === 1 || removeRequestState === 1
        running: true
        size: BusyIndicatorSize.Small
        anchors.centerIn: parent
    }
}
