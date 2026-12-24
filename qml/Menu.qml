import QtQuick 2.0
import Sailfish.Silica 1.0
import nemishkor.MovieSailor 1.0

Item {

    property int buttonWidth: Screen.width / buttons.count
    property int buttonHeight: Theme.itemSizeMedium

    ListModel {
        id: buttons

        ListElement {
            icon: "icon-m-search"
            page: "pages/SearchPage.qml"
            focused: false
        }

        ListElement {
            icon: "icon-m-media-artists"
            page: "pages/AccountPage.qml"
            focused: false
        }

        ListElement {
            icon: "icon-m-developer-mode"
            page: "pages/SettingsPage.qml"
            focused: false
        }
    }

    Repeater {
        model: buttons
        delegate: Rectangle {
            height: buttonHeight
            width: buttonWidth
            x: width * index
            y: Screen.height - height
            gradient: Gradient {
                GradientStop { position: 0.0; color: Theme.rgba(Theme.highlightBackgroundColor, 0.15) }
                GradientStop { position: 1.0; color: Theme.rgba(Theme.highlightBackgroundColor, 0.3) }
            }

            Rectangle {
                anchors.fill: parent
                color: model.focused ? Theme.highlightDimmerColor : "transparent"

                Behavior on color {
                    ColorAnimation {
                        duration: 200
                    }
                }
            }
        }
    }

    Connections {
        target: App
        onMenuChanged: {
            selectedButtonBackground.x = buttonWidth * App.menu
            console.log("new x", selectedButtonBackground.x)
        }
    }

    Rectangle {
        id: selectedButtonBackground
        width: buttonWidth
        height: buttonHeight
        x: width * App.menu
        y: Screen.height - height
        color: Theme.secondaryHighlightColor
        z: 1

        Behavior on x {
            NumberAnimation {
                duration: 400
                easing.type: Easing.OutCubic
            }
        }
    }

    Repeater {
        id: dockButtonsIcons

        z: 2
        model: buttons
        delegate: Item {
            z: 2
            property bool isCurrent: index === App.menu

            height: buttonHeight
            width: buttonWidth
            x: width * index
            y: Screen.height - height

            Image {
                z: 2
                anchors.centerIn: parent
                source: "image://theme/" + model.icon + "?"
                        + (!isCurrent
                           && listMouseArea.pressed ? Theme.highlightColor : Theme.primaryColor)
                transform: Rotation {
                    origin.x: 50
                    origin.y: 50
                    angle: orientation === Orientation.Portrait ? 0 : 90
                }
            }

            MouseArea {
                id: listMouseArea
                anchors.fill: parent
                onPressedChanged: model.focused = pressed
                onClicked: {
                    if (isCurrent)
                        return
                    App.menu = index
                    pageStack.replaceAbove(null,
                                           Qt.resolvedUrl(model.page), {},
                                           PageStackAction.Immediate)
                }
            }
        }
    }
}
