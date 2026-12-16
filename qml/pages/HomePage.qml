import QtQuick 2.6
import QtQml.Models 2.3
import Sailfish.Silica 1.0
import "../components"

BasePage {
    id: homePage

    property bool busy: homePage.status === PageStatus.Active

    SilicaFlickable {
        id: flickable
        anchors.fill: parent

        SilicaListView {
            id: slideshowView

            orientation: Qt.Horizontal
            snapMode: ListView.SnapOneItem
            clip: true
            anchors.fill: parent
            highlightRangeMode: ListView.StrictlyEnforceRange

            model: ObjectModel {
                id: objectModel
                Component {
                    id: notificationsView

                    width: slideshowView.width
                    height: slideshowView.height

                }

                MessagesListView {
                    id: messagesView
                    busy: sailreadsManager.busy
                    width: slideshowView.width
                    height: slideshowView.height
                    header: PageHeader { title: qsTr("Messages: %1".arg(messagesFolder.name)) }
                    cacheBuffer: homePage.height
                    property string prevKey: ""
                    model: MessagesModel {
                        id: messagesModel
                        folder: {
                            if (messagesView.active) {
                                messagesView.prevKey = messagesFolder.key
                                return messagesFolder.key
                            }
                            else {
                                return messagesView.prevKey
                            }
                        }
                    }
                    active: slideshowView.currentIndex === 1
                }

                FriendsRequestsListView {
                    id: friendsRequestsView
                    busy: sailreadsManager.busy
                    width: slideshowView.width
                    height: slideshowView.height
                    header: PageHeader { title: qsTr("Friends Requests") }
                    cacheBuffer: homePage.height
                    active: slideshowView.currentIndex === 2
                }

                FriendsRecommendationsListView {
                    id: friendsRecommendationsView
                    busy: sailreadsManager.busy
                    width: slideshowView.width
                    height: slideshowView.height
                    header: PageHeader { title: qsTr("Friends Recommendations") }
                    cacheBuffer: homePage.height
                    active: slideshowView.currentIndex === 3
                }
            }
        }

        NavigationBar {
            id: navigationBar
            anchors {
                left: parent.left
                right: parent.right
                bottom: parent.bottom
                bottomMargin: Theme.paddingSmall
            }

            NavigationButton {
                width: parent.width / 4
                icon.source: "image://theme/icon-m-region"
                text: qsTr("Notifications")
                fontSize: Theme.fontSizeExtraSmall
                selected: slideshowView.currentIndex == 0
                onClicked: slideshowView.currentIndex = 0
            }

            NavigationButton {
                width: parent.width / 4
                icon.source: "image://theme/icon-m-mail"
                text: qsTr("Messages")
                fontSize: Theme.fontSizeExtraSmall
                selected: slideshowView.currentIndex == 1
                onClicked: slideshowView.currentIndex = 1
            }

            NavigationButton {
                width: parent.width / 4
                icon.source: "image://theme/icon-m-add"
                text: qsTr("Requests")
                fontSize: Theme.fontSizeExtraSmall
                selected: slideshowView.currentIndex == 2
                onClicked: slideshowView.currentIndex = 2
            }

            NavigationButton {
                width: parent.width / 4
                icon.source: "image://theme/icon-m-like"
                text: qsTr("Recommendations")
                fontSize: Theme.fontSizeExtraSmall
                selected: slideshowView.currentIndex == 3
                onClicked: slideshowView.currentIndex = 3
            }
        }
    }

    BusyIndicator {
        size: BusyIndicatorSize.Large
        anchors.centerIn: parent
        running: homePage.busy
        visible: running
    }
}
