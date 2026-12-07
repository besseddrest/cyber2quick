pragma ComponentBehavior: Bound
import QtQuick.Shapes
import QtQuick
import "../paths"
import QtQuick.Layouts
import Quickshell.Networking

RowLayout {
    id: container
    spacing: 0
    Layout.alignment: Qt.AlignTop

    Shape {
        ShapePath {
            fillColor: "transparent"
            strokeWidth: 2
            strokeColor: "#53F6FF"
            startX: 0
            startY: 2
            PathLine {
                x: 0
                y: 50
            }
        }
    }
    Shape {
        id: root

        property string variant: "default"
        property string bgDefault: "#CC53F6FF"

        OneChamfer {
            // borderWidth: 0
            borderColor: "#CC53F6FF"
            backfill: root.bgDefault
        }
    }
}
