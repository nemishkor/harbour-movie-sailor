import QtQuick 2.0
import Sailfish.Silica 1.0
import "../components"

BasePage {
    id: root

    property var service: app.searchService

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: column.height

        SearchColumn { id: column }
    }
}
