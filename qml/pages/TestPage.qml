import QtQuick 2.6
import Sailfish.Silica 1.0

Page {
    id: page
    allowedOrientations: Orientation.All

    Item {
        id: container
        anchors.centerIn: parent
        width: parent.width - Theme.paddingLarge * 2
        height: width * 0.66

        Image {
            id: photo
            anchors.fill: parent
            source: "qrc:/images/NetworkError460.png"
            fillMode: Image.PreserveAspectCrop
            smooth: true
            visible: false
        }

        Item {
            anchors.fill: photo

            ShaderEffectSource {
                id: effectSource
                sourceItem: photo
                hideSource: true
                live: true
            }

            ShaderEffect {
                id: ripple
                anchors.fill: parent

                // Fragment shader source, built as a joined string (no multi-line literals needed)
                readonly property string rippleFrag: [
                    "varying highp vec2 qt_TexCoord0;",
                    "uniform lowp float qt_Opacity;",
                    "uniform sampler2D source;",
                    "uniform highp vec2 center;",
                    "uniform highp float aspect;",
                    "uniform highp float progress;",
                    "uniform highp float amplitude;",
                    "void main() {",
                    "    highp vec2 uv = qt_TexCoord0;",
                    "    if (progress >= 1.0) {",
                    "        gl_FragColor = texture2D(source, uv) * qt_Opacity;",
                    "        return;",
                    "    }",
                    "    highp vec2 delta = uv - center;",
                    "    delta.x *= aspect;",
                    "    highp float dist = length(delta);",
                    "    highp float x = dist - progress * 0.9;",
                    "    highp float wave = sin(x * 45.0);",
                    "    highp float ring = exp(-(x * x) * 150.0);",
                    "    highp float fade = 1.0 - progress;",
                    "    highp vec2 dir = dist > 0.0001 ? delta / dist : vec2(0.0);",
                    "    dir.x /= aspect;",
                    "    highp vec2 offset = dir * wave * ring * amplitude * fade;",
                    "    gl_FragColor = texture2D(source, uv + offset) * qt_Opacity;",
                    "}"
                ].join("\n")

                property variant source: effectSource
                property vector2d center: Qt.vector2d(0.5, 0.5)
                property real aspect: width / height
                property real progress: 1.0 // 1.0 = idle, no distortion
                property real amplitude: 0.025

                fragmentShader: rippleFrag
            }

            MouseArea {
                anchors.fill: parent
                onClicked: {
                    ripple.center = Qt.vector2d(mouse.x / width, mouse.y / height)
                    rippleAnim.restart()
                }
            }

            NumberAnimation {
                id: rippleAnim
                target: ripple
                property: "progress"
                from: 0.0
                to: 1.0
                duration: 1500
                easing.type: Easing.OutCubic
            }
        }
    }
}
