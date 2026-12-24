import QtQuick 2.0
import Sailfish.Silica 1.0
import "pages"

ApplicationWindow {
    id: window

    initialPage: Component {
        HomePage {
            id: homePage
            onSwipeProgressChanged: {
                menu.swipeProgress = swipeProgress
            }
            Component.onCompleted: {
                menu.topPage = homePage
                menu.listViewComponent = homePage.listViewComponent
            }
        }
    }
    cover: Qt.resolvedUrl("cover/CoverPage.qml")
    allowedOrientations: defaultAllowedOrientations

    Menu {
        id: menu
        z: 1
        pageStack: window.pageStack
        visible: window.pageStack.panelSize == 0
    }
}
