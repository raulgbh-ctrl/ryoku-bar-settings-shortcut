pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Shapes
import Ryoku.PluginKit.Singletons

// A thin-stroke sliders icon on the bar; clicking it opens QS Bar Settings.
Item {
    id: root

    property var pluginApi
    property var screen
    property bool active: false
    property string density: "glyph"
    property real s: 1
    property real widthBudget: 0

    readonly property var service: pluginApi ? pluginApi.mainInstance : null
    readonly property real box: 15 * root.s

    implicitWidth: box + 14 * root.s
    implicitHeight: box + 10 * root.s

    // Soft hover pill, like the other bar items.
    Rectangle {
        anchors.fill: parent
        radius: height / 2
        color: Theme.sheen
        opacity: mouse.containsMouse ? 1 : 0
        Behavior on opacity { NumberAnimation { duration: 140; easing.type: Easing.OutCubic } }
    }

    // Drawn in a 24x24 box with the same stroke weight as the shell's own glyphs.
    Shape {
        id: glyph
        anchors.centerIn: parent
        width: root.box
        height: root.box
        preferredRendererType: Shape.CurveRenderer
        readonly property real u: width / 24

        ShapePath {
            strokeColor: mouse.containsMouse ? Theme.bright : Theme.dim
            strokeWidth: 1.8 * glyph.u
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap
            joinStyle: ShapePath.RoundJoin
            scale: Qt.size(glyph.u, glyph.u)
            PathSvg { path: "M21 5h-7 M10 5H3 M21 12h-9 M8 12H3 M21 19h-5 M12 19H3 M14 2.5v5 M8 9.5v5 M16 16.5v5" }
            Behavior on strokeColor { ColorAnimation { duration: 140 } }
        }
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: if (root.service) root.service.openBarSettings()
    }
}
