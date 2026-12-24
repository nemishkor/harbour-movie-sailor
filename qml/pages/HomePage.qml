import QtQuick 2.0
import Sailfish.Silica 1.0
import nemishkor.MovieSailor 1.0
import "../components"

BasePage {
    id: page
    allowedOrientations: Orientation.All
    readonly property real swipeProgress: listView.width > 0
        ? (listView.contentX - listView.originX) / listView.width
        : 0
    readonly property var listViewComponent: listView
    // Map a type string to its delegate file
    function delegateSource(type) {
        switch (type) {
            case "search":  return Qt.resolvedUrl("Search.qml")
            case "account":  return Qt.resolvedUrl("Account.qml")
            case "settings": return Qt.resolvedUrl("Settings.qml")
            default:        return ""
        }
    }

    onStatusChanged: {
        if (status === PageStatus.Activating) {
            App.historyService.loadLastHistoryItem()
        }
    }

    ListView {
        id: listView
        clip: true
        // 0.0 = first page, 0.5 = halfway between page 0 and 1, 1.0 = second page, ...
        readonly property real swipeProgress: listView.width > 0
            ? (listView.contentX - listView.originX) / listView.width
            : 0
        anchors.fill: parent
        snapMode: ListView.SnapOneItem
        orientation: ListView.Horizontal
        highlightRangeMode: ListView.StrictlyEnforceRange
        Component.onCompleted: {
            listView.positionViewAtIndex(0, ListView.SnapPosition)
        }
        model: ListModel {
            ListElement { type: "search" }
            ListElement { type: "account" }
            ListElement { type: "settings" }
        }

        delegate: Loader {
            id: loader
            width: ListView.view.width
            height: ListView.view.height
            source: page.delegateSource(model.type)
        }
    }
}
