import QtQuick 2.0
import Sailfish.Silica 1.0
import nemishkor.MovieSailor 1.0
import "./components"

Item {
    id: menu
    property var pageStack
    property var topPage
    property var listViewComponent
    property int buttonWidth: Screen.width / buttons.count
    property int buttonHeight: Theme.itemSizeMedium
    property string state: "MAXIMIZED"
    property int minimizedX: App.settings.minimizeDockToRight ? (Screen.width - Theme.horizontalPageMargin - Theme.itemSizeMedium) : Theme.horizontalPageMargin
    property real swipeProgress: 0

    Connections {
        target: pageStack
        onDepthChanged: {
            if (App.settings.minimizeDockMenu) {
                menu.state = pageStack.depth === 1 ? "MAXIMIZED" : "MINIMIZED"
            } else {
                menu.state = "MAXIMIZED"
            }
        }
    }

    ListModel {
        id: buttons

        ListElement {
            icon: "icon-m-search"
            focused: false
        }

        ListElement {
            icon: "icon-m-media-artists"
            focused: false
        }

        ListElement {
            icon: "icon-m-developer-mode"
            focused: false
        }
    }

    Repeater {
        model: buttons
        delegate: Rectangle {
            id: buttonBg
            height: buttonHeight
            width: buttonWidth
            y: Screen.height - height
            state: menu.state
            gradient: Gradient {
                GradientStop { position: 0.0; color: Theme.rgba(Theme.highlightBackgroundColor, 0.15) }
                GradientStop { position: 1.0; color: Theme.rgba(Theme.highlightBackgroundColor, 0.3) }
            }
            states: [
                State {
                    name: "MINIMIZED"
                    PropertyChanges {
                        target: buttonBg
                        radius: buttonHeight / 2
                        width: buttonHeight
                        x: menu.minimizedX
                        y: Screen.height - height - Theme.horizontalPageMargin
                        opacity: 0.0
                    }
                },
                State {
                    name: "MAXIMIZED"
                    PropertyChanges {
                        target: buttonBg
                        radius: 0
                        width: buttonWidth
                        x: width * index
                        y: Screen.height - height
                        opacity: 1.0
                    }
                }
            ]
            transitions: [
                Transition {
                    from: "MINIMIZED"
                    to: "MAXIMIZED"
                    NumberAnimation {
                        properties: "radius,width,x,y"
                        duration: 400
                        easing.type: Easing.OutCubic
                    }
                    NumberAnimation {
                        properties: "opacity"
                        duration: 400
                    }
                },
                Transition {
                    from: "MAXIMIZED"
                    to: "MINIMIZED"
                    SequentialAnimation {
                        PauseAnimation { duration: 200 }
                        NumberAnimation {
                            properties: "radius,width,x,y"
                            duration: 600
                            easing.type: Easing.OutCubic
                        }
                    }
                    NumberAnimation {
                        properties: "opacity"
                        duration: 400
                    }
                }
            ]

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

    Rectangle {
        id: selectedButtonBackground
        height: buttonHeight
        color: {
            if (state === "MINIMIZED") {
                if (minimizedMouseArea.pressed)
                    return Theme.highlightColor
                return Theme.secondaryColor
            }

            return Theme.secondaryHighlightColor
        }
        z: 1
        x: buttonWidth * swipeProgress
        state: menu.state

        Behavior on color {
            ColorAnimation {
                duration: 400
            }
        }
        states: [
            State {
                name: "MINIMIZED"
                PropertyChanges {
                    target: selectedButtonBackground
                    radius: buttonHeight / 2
                    width: buttonHeight
                    y: Screen.height - height - Theme.horizontalPageMargin
                    x: menu.minimizedX
                    opacity: Theme.opacityFaint
                }
            },
            State {
                name: "MAXIMIZED"
                PropertyChanges {
                    target: selectedButtonBackground
                    radius: 0
                    width: buttonWidth
                    y: Screen.height - height
                    x: buttonWidth * swipeProgress
                    opacity: 1.0
                }
            }
        ]
        transitions: [
            Transition {
                from: "MINIMIZED"
                to: "MAXIMIZED"
                NumberAnimation {
                    properties: "opacity,radius,width,x,y"
                    duration: 400
                    easing.type: Easing.OutCubic
                }
            },
            Transition {
                from: "MAXIMIZED"
                to: "MINIMIZED"
                SequentialAnimation {
                    PauseAnimation { duration: 200 }
                    NumberAnimation {
                        properties: "opacity,radius,width,x,y"
                        duration: 600
                        easing.type: Easing.OutCubic
                    }
                }
            }
        ]

    }
    MouseArea {
        z: 3
        id: minimizedMouseArea
        visible: menu.state === "MINIMIZED"
        anchors.fill: selectedButtonBackground
        onClicked: pageStack.pop(topPage, PageStackAction.Animated)
    }

    Repeater {
        id: dockButtonsIcons

        z: 2
        model: buttons
        delegate: Item {
            id: buttonIcon
            z: 2
            property bool isCurrent: index === menu.listViewComponent.currentIndex

            height: buttonHeight
            width: buttonWidth
            x: width * index
            y: Screen.height - height
            state: menu.state
            visible: opacity > 0.0
            states: [
                State {
                    name: "MINIMIZED"
                    PropertyChanges {
                        target: buttonIcon
                        width: buttonHeight
                        x: menu.minimizedX
                        y: Screen.height - height - Theme.horizontalPageMargin
                        opacity: isCurrent ? 1.0 : 0.0
                    }
                },
                State {
                    name: "MAXIMIZED"
                    PropertyChanges {
                        target: buttonIcon
                        width: buttonWidth
                        x: width * index
                        y: Screen.height - height
                        opacity: 1.0
                    }
                }
            ]
            transitions: [
                Transition {
                    from: "MINIMIZED"
                    to: "MAXIMIZED"
                    NumberAnimation {
                        properties: "width,x,y"
                        duration: 400
                        easing.type: Easing.OutCubic
                    }
                    NumberAnimation {
                        properties: "opacity"
                        duration: 400
                    }
                },
                Transition {
                    from: "MAXIMIZED"
                    to: "MINIMIZED"
                    SequentialAnimation {
                        PauseAnimation { duration: 200 }
                        NumberAnimation {
                            properties: "width,x,y"
                            duration: 600
                            easing.type: Easing.OutCubic
                        }
                    }
                    NumberAnimation {
                        properties: "opacity"
                        duration: 400
                    }
                }
            ]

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
                visible: menu.state === "MAXIMIZED"
                onPressedChanged: model.focused = pressed
                onClicked: {
                    if (menu.pageStack.depth > 1) {
                        pageStack.pop(menu.topPage, PageStackAction.Animated)
                    }
                    menu.listViewComponent.positionViewAtIndex(index, ListView.SnapPosition)
                }
            }
        }
    }
}
