import QtQuick 2.0
import Sailfish.Silica 1.0

IconButton {
    icon.source: "image://theme/icon-m-share?"
                 + (pressed ? Theme.highlightColor : Theme.primaryColor)
    onClicked: {
        shareAction.resources = [{
                                     "type": "text/x-url",
                                     "linkTitle": movie.title,
                                     "status": "https://www.themoviedb.org/movie/" + movie.id
                                 }]
        shareAction.trigger()
    }
}
