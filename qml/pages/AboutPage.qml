import QtQuick 2.0
import Sailfish.Silica 1.0
import nemishkor.MovieSailor 1.0
import "../components"

BasePage {
    id: root

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: column.height

        Column {
            id: column

            visible: App.account.id !== 0
            width: parent.width
            spacing: Theme.paddingMedium

            PageHeader {
                title: qsTr("About")
            }

            Label {
                text: qsTr("Version: 0.12")
                width: parent.width - 2 * Theme.horizontalPageMargin
                x: Theme.horizontalPageMargin
            }

            Label {
                text: qsTr("Unofficial client to TMDB")
                textFormat: Text.PlainText
                wrapMode: Text.WordWrap
                width: parent.width - 2 * Theme.horizontalPageMargin
                x: Theme.horizontalPageMargin
            }

            SectionHeader {
                text: qsTr("Funding")
            }

            Label {
                x: Theme.horizontalPageMargin + Theme.iconSizeSmall + Theme.paddingSmall
                width: parent.width - 2 * x
                text: "LiberaPay"
                color: Theme.highlightColor

                Image {
                    anchors.right: parent.left
                    anchors.rightMargin: Theme.paddingSmall
                    anchors.verticalCenter: parent.verticalCenter
                    source: "qrc:/images/icons/images/icons/Liberapay.svg"
                    sourceSize: Qt.size(Theme.iconSizeSmall,
                                        Theme.iconSizeSmall)

                    Image {
                        source: parent.source
                        width: 0
                        height: 0
                    }
                }
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - x * 2
                text: "@SailfishOScommunityTeam"
                color: Theme.secondaryHighlightColor
                font.pixelSize: Theme.fontSizeSmall
            }

            Image {
                source: "https://img.shields.io/liberapay/receives/SailfishOScommunityTeam"
                sourceSize: Qt.size(img.sourceSize.width * 1.5,
                                    img.sourceSize.height * 1.5)
                x: Theme.horizontalPageMargin

                Image {
                    id: img

                    source: parent.source
                    width: 0
                    height: 0
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: Qt.openUrlExternally(
                                   "https://liberapay.com/SailfishOScommunityTeam/")
                }
            }

            Button {
                x: Theme.horizontalPageMargin
                text: qsTr("Support")
                preferredWidth: Theme.buttonWidthSmall
                onClicked: Qt.openUrlExternally(
                               "https://liberapay.com/SailfishOScommunityTeam/")
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - x * 2
                text: qsTr("@nemishkor")
                color: Theme.secondaryHighlightColor
                font.pixelSize: Theme.fontSizeSmall
            }

            Image {
                source: "https://img.shields.io/liberapay/receives/nemishkor"
                sourceSize: Qt.size(img2.sourceSize.width * 1.5,
                                    img2.sourceSize.height * 1.5)
                x: Theme.horizontalPageMargin

                Image {
                    id: img2

                    source: parent.source
                    width: 0
                    height: 0
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: Qt.openUrlExternally(
                                   "https://liberapay.com/nemishkor/")
                }
            }

            Button {
                x: Theme.horizontalPageMargin
                text: qsTr("Support")
                preferredWidth: Theme.buttonWidthSmall
                onClicked: Qt.openUrlExternally(
                               "https://liberapay.com/nemishkor/")
            }

            SectionHeader {
                text: qsTr("Links")
            }

            Button {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "TMDB website"
                onClicked: Qt.openUrlExternally("https://www.themoviedb.org/")
            }

            Button {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "OpenRepos"
                onClicked: Qt.openUrlExternally(
                               "https://openrepos.net/content/nemishkor/movie-sailor")
            }

            Button {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Contact (SFOS forum)"
                onClicked: Qt.openUrlExternally(
                               "https://forum.sailfishos.org/u/nemishkor/summary")
            }

            Button {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Source code (GitHub)"
                onClicked: Qt.openUrlExternally(
                               "https://github.com/nemishkor/harbour-movie-sailor")
            }

            Label {
                text: "Social icons created by Freepik - Flaticon"
                width: parent.width - 2 * Theme.horizontalPageMargin
                x: Theme.horizontalPageMargin
                wrapMode: "WordWrap"
                MouseArea {
                    anchors.fill: parent
                    onClicked: Qt.openUrlExternally("https://www.flaticon.com")
                }
            }

            Label {
                text: "\"Tv Television Old Vintage\", \"Cinema Pop Corn Popcorn Movies\", \"Tv Television Old Vintage\", "
                      + "\"Deny\", \"Button Circle Round Add\", \"Compass\", "
                      + "\"Cinema Film\", \"Heart\", \"Coin\", \"Calendar\", \"Star\" icons are created by wishforge.games "
                      + "under CC Attribution License"
                width: parent.width - 2 * Theme.horizontalPageMargin
                x: Theme.horizontalPageMargin
                wrapMode: "WordWrap"
                MouseArea {
                    anchors.fill: parent
                    onClicked: Qt.openUrlExternally(
                                   "https://www.svgrepo.com/author/wishforge.games/")
                }
            }

            Label {
                text: "\"Coin\" icon is created by Vlad Cristea under CC Attribution License"
                width: parent.width - 2 * Theme.horizontalPageMargin
                x: Theme.horizontalPageMargin
                wrapMode: "WordWrap"
                MouseArea {
                    anchors.fill: parent
                    onClicked: Qt.openUrlExternally(
                                   "https://www.svgrepo.com/author/Vlad%20Cristea/")
                }
            }
        }
    }
}
