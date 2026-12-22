import QtQuick 2.0
import Sailfish.Silica 1.0
import nemishkor.MovieSailor 1.0

Item {
    id: root

    property Item sourceItem

    anchors.fill: parent

    ShaderEffectSource {
        id: effectSource
        sourceItem: root.sourceItem
        hideSource: true
        live: true
    }

    Component.onCompleted: {
        console.log("DUNE EFFECT")
    }

    ShaderEffect {
        id: ripple
        anchors.fill: parent

        // Fragment shader source, built as a joined string (no multi-line literals needed)
        readonly property string rippleFrag: [
            "varying highp vec2 qt_TexCoord0;",
            "uniform lowp float qt_Opacity;",
            "uniform sampler2D source;",
            "uniform highp float time;",
            "highp float hash(highp vec2 p) {",
            "    return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453);",
            "}",
            "void main() {",
// Heat shimmer (desert haze)
//            "   highp vec2 uv = qt_TexCoord0;",
//            "   highp float heat = smoothstep(0.4, 1.0, uv.y);",
//            "   uv.x += sin(uv.y * 40.0 + time * 2.0) * 0.004 * heat;",
//            "   uv.x += sin(uv.y * 17.0 - time * 1.3) * 0.002 * heat;",
//            "   gl_FragColor = texture2D(source, uv) * qt_Opacity;",

// Wind-blown sand ripples
//            "   highp vec2 uv = qt_TexCoord0;",
//            "   highp float ridge = sin((uv.x * 0.8 + uv.y) * 35.0 - time * 3.0);",
//            "   highp float mask = smoothstep(0.5, 1.0, uv.y);",   // only affects lower half
//            "   uv += vec2(ridge * 0.004, ridge * 0.002) * mask;",
//            "   gl_FragColor = texture2D(source, uv) * qt_Opacity;",

// Sandstorm (drifting grain overlay)
//            "   highp vec2 uv = qt_TexCoord0;",
//            "   highp vec4 col = texture2D(source, uv);",
//            "   highp vec2 grainUv = uv * vec2(360.0, 180.0) + vec2(time * 20.0, 0.0);",
//            "   highp float grain = hash(floor(grainUv));",
//            "   highp float dust = smoothstep(0.97, 1.0, grain) * 0.35;",
//            "   col.rgb = mix(col.rgb, vec3(0.85, 0.65, 0.4), 0.08);",   // warm tint
//            "   col.rgb += dust;",
//            "   gl_FragColor = col * qt_Opacity;",

// Combined sand (wind ripple + grain)
            "   highp vec2 uv = qt_TexCoord0;",
            "   highp float ridge = sin((uv.x * 0.8 + uv.y) * 35.0 - time * 3.0);",
            "   highp float mask = smoothstep(0.5, 1.0, uv.y);",
            "   uv += vec2(ridge * 0.004, ridge * 0.002) * mask;",
            "   highp vec4 col = texture2D(source, uv);",
            "   highp float grain = hash(floor(uv * vec2(360.0, 180.0) + vec2(time * 20.0, 0.0)));",
            "   col.rgb = mix(col.rgb, vec3(0.85, 0.65, 0.4), 0.08);",
            "   col.rgb += smoothstep(0.98, 1.0, grain) * 0.35;",
            "   gl_FragColor = col * qt_Opacity;",
            "}"
        ].join("\n")

        property variant source: effectSource
        property real time: 0
        NumberAnimation on time {
            id: anim
            from: 0; to: 1000
            duration: 1000000    // 1 unit per second
            loops: Animation.Infinite
            running: false
        }

        fragmentShader: rippleFrag
    }

    MouseArea {
        anchors.fill: parent
        onClicked: {
            anim.start()
            if (App.achievements.add("dune")) {
                Notices.show(
                            qsTr("Achievement unlocked"),
                            Notice.Long,
                            Notice.Bottom,
                            0,
                            -Theme.itemSizeMedium)
            }
        }
    }
}
