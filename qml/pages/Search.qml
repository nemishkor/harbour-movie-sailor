import QtQuick 2.0
import Sailfish.Silica 1.0
import "../components"

SilicaFlickable {
    id: root
    anchors.fill: parent
    contentHeight: column.height

    SearchColumn {
        id: column
    }
}
