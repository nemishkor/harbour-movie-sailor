import QtQuick 2.0
import Sailfish.Silica 1.0
import nemishkor.MovieSailor 1.0

ListView {
    visible: count > 0
    width: parent.width
    interactive: false
    height: contentHeight
    header: SectionHeader { text: qsTr("Release dates") }
    delegate: Item {
        width: column.width
        height: Theme.itemSizeSmall

        Flow {
            id: firstRow
            x: Theme.horizontalPageMargin
            width: parent.width - 2 * x
            spacing: Theme.paddingMedium
            Label {
                text: model.releaseDate.substring(0, 10)
                color: Theme.highlightColor
            }
            Label {
                color: Theme.highlightColor
                text: model.certification
                Rectangle {
                    anchors.top: parent.top
                    anchors.left: parent.left
                    anchors.topMargin: -Theme.paddingSmall
                    anchors.leftMargin: -Theme.paddingSmall
                    height: parent.height + 2 * Theme.paddingSmall
                    width: parent.width + 2 * Theme.paddingSmall
                    radius: 5 * Theme.pixelRatio
                    color: Theme.highlightDimmerColor
                    z: -1
                }
            }
            Label {
                color: Theme.highlightColor
                text: {
                    if (model.type === 1) {
                        return qsTr("Premiere")
                    }
                    if (model.type === 2) {
                        return qsTr("Theatrical (limited)")
                    }
                    if (model.type === 3) {
                        return qsTr("Theatrical")
                    }
                    if (model.type === 4) {
                        return qsTr("Digital")
                    }
                    if (model.type === 5) {
                        return qsTr("Physical")
                    }
                    if (model.type === 6) {
                        return qsTr("TV")
                    }
                    return "Unknown release type"
                }
            }
        }

        Label {
            width: parent.width - 2 * Theme.horizontalPageMargin
            x: Theme.horizontalPageMargin
            anchors.top: firstRow.bottom
            anchors.topMargin: Theme.paddingSmall
            text: {
                var t = model.note
                if (t !== "") {
                    t += ". "
                }
                t += model.descriptors
                return t
            }
            font.pixelSize: Theme.fontSizeSmall
            color: Theme.secondaryHighlightColor
        }
    }
}
