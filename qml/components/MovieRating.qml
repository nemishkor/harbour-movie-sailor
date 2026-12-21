import QtQuick 2.0
import Sailfish.Silica 1.0

Row {
    id: rating
    width: parent.width
    spacing: Theme.paddingMedium

    property int voteCount: 0
    property double voteAvarage: 0.0

    RatingCircle {
        id: voteAvarageCircle

        voteCount: rating.voteCount
        voteAvarage: rating.voteAvarage
    }

    Column {
        anchors.verticalCenter: parent.verticalCenter

        Label {
            text: rating.voteCount > 0 ? rating.voteCount : ""
        }

        Label {
            text: rating.voteCount > 0 ? (rating.voteCount === 1 ? qsTr("vote") : qsTr(
                                                                       "votes")) : qsTr(
                                             "no\nvotes")
            font.pixelSize: Theme.fontSizeSmall
            color: Theme.secondaryColor
        }
    }
}
