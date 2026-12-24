import QtQuick 2.0
import Sailfish.Silica 1.0
import nemishkor.MovieSailor 1.0

Page {
    allowedOrientations: Orientation.All
    clip: !App.settings.minimizeDockMenu || pageStack.depth === 1

    onStatusChanged: {
        pageContainer.anchors.bottomMargin = Theme.itemSizeMedium
    }
}
