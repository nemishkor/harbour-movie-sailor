import QtQuick 2.0
import Sailfish.Silica 1.0

IconButton {
    property string url: ""
    property string entityTitle: ""
    icon.source: "image://theme/icon-m-share?"
                 + (pressed ? Theme.highlightColor : Theme.primaryColor)
    onClicked: {
        shareAction.resources = [{
                                     "type": "text/x-url",
                                     "linkTitle": entityTitle,
                                     "status": url
                                 }]
        shareAction.trigger()
    }
}
