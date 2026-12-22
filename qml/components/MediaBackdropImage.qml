import QtQuick 2.0
import Sailfish.Silica 1.0
import nemishkor.MovieSailor 1.0
import "backdropEffects"

Item {
    id: root

    property string source

    width: parent.width
    height: backdropImage.height + Theme.paddingMedium
    visible: root.source !== ""
    opacity: backdropImage.status == Image.Ready ? 1.0 : 0.0

    Behavior on opacity {
        NumberAnimation {
            duration: 400
        }
    }

    Image {
        id: backdropImage

        source: root.source === "" ? "" : (App.config.model.imagesSecureBaseUrl
                                           + App.config.model.backdropSize + root.source)
        width: parent.width
        fillMode: Image.PreserveAspectFit
    }

    Loader {
        anchors.fill: parent
        active: backdropImage.status === Image.Ready
        sourceComponent: {
            if (typeof movie !== "undefined") {
                if ([447277, 10144].indexOf(movie.id) !== -1) {
                    return waterComponent
                }
                for (var i = 0; i < movie.keywords.length; i++) {
                    if (["water", "underwater"].indexOf(movie.keywords[i]) !== -1) {
                        return waterComponent
                    }
                }
                if ([1170608, 438631, 693134].indexOf(movie.id) !== -1) {
                    return duneComponent
                }
            } else {
                if (typeof tv !== "undefined") {
                    if ([2675].indexOf(tv.id) !== -1) {
                        return waterComponent
                    }
                }
            }
        }
    }

    Component {
        id: waterComponent
        BackdropWaterEffect {
            sourceItem: backdropImage
        }
    }

    Component {
        id: duneComponent
        DuneEffect {
            sourceItem: backdropImage
        }
    }
}
