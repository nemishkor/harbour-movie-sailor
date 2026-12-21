import QtQuick 2.0
import Sailfish.Silica 1.0

Row {
    width: parent.width
    spacing: Theme.paddingMedium

    RatingCircle {
        id: voteAvarageCircle

        voteCount: movie.voteCount
        voteAvarage: movie.voteAvarage
    }

    Column {
        anchors.verticalCenter: parent.verticalCenter

        Label {
            text: movie.voteCount > 0 ? movie.voteCount : ""
        }

        Label {
            text: movie.voteCount > 0 ? (movie.voteCount === 1 ? qsTr("vote") : qsTr(
                                                                     "votes")) : qsTr(
                                            "no\nvotes")
            font.pixelSize: Theme.fontSizeSmall
            color: Theme.secondaryColor
        }
    }
}
