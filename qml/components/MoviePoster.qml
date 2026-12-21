import QtQuick 2.0
import Sailfish.Silica 1.0

Image {
    id: poster

    fillMode: Image.PreserveAspectFit
    source: movie.posterPreviewUrl

    BusyIndicator {
        visible: parent.status === Image.Loading
        running: true
        size: BusyIndicatorSize.Small
        anchors.centerIn: parent
    }
}
