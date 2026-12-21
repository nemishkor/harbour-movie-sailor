import QtQuick 2.0
import Sailfish.Silica 1.0

IconButton {
    icon.source: "image://theme/icon-m-website?"
                 + (pressed ? Theme.highlightColor : Theme.primaryColor)
    onClicked: linksModal.show = true
}
