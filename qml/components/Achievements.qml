import QtQuick 2.0
import QtGraphicalEffects 1.0
import Sailfish.Silica 1.0
import nemishkor.MovieSailor 1.0

GridView {
    id: achievementsGrid
    x: Theme.horizontalPageMargin
    width: parent.width - 2 * x
    property int iconSize: Theme.iconSizeLarge
    property int itemSize: iconSize + Theme.paddingSmall * 2
    property int columns: Math.floor(width / itemSize)
    height: itemSize * Math.ceil(App.achievements.list.length / columns)
    model: App.achievements.list
    interactive: false

    delegate: Item {
        width: achievementsGrid.itemSize
        height: width

        Item {
            width: achievementsGrid.iconSize
            height: width

            Image {
                id: svgMask
                anchors.fill: parent
                source: "qrc:/images/achievements/bg.svg"
                sourceSize: Qt.size(parent.width, parent.height)
                smooth: true
                visible: false
            }

            Rectangle {
                id: gradientRect
                anchors.fill: svgMask
                visible: false

                gradient: Gradient {
                    GradientStop {
                        // top color
                        position: 0.0;
                        color: {
                            var colors = {
                                water: "#01b7e3",
                                dune: "#fecd66",
                            }

                            return colors[modelData] || "#ff5f6d"
                        }
                    }
                    GradientStop {
                        // bottom color
                        position: 1.0;
                        color: {
                            var colors = {
                                water: "#0f4ca1",
                                dune: "#f99e11",
                            }

                            return colors[modelData] || "#4a00e0"
                        }
                    }
                }
            }

            OpacityMask {
                anchors.fill: svgMask
                source: gradientRect
                maskSource: svgMask
            }

            Image {
                z: 1
                anchors.centerIn: parent
                width: Theme.iconSizeMedium
                height: width
                source: "qrc:/images/achievements/" + modelData + ".svg"
                sourceSize: Qt.size(width, height)

                Image {
                    id: img

                    source: parent.source
                    width: 0
                    height: 0
                }
            }
        }
    }
}
