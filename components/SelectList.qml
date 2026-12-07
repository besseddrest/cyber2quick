pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Layouts
import QtQuick.Shapes
import "shapes"
import "paths"

RowLayout {
    id: rowContainer
    anchors.fill: parent
    anchors.margins: 50
    spacing: 5

    Shape {
        Layout.alignment: Qt.AlignTop
        OneChamfer {
            borderColor: "#F75049"
            borderWidth: 2
            backfill: "#CC0E0E17"
            xLen: 150
            yLen: 35
            chamfer: 10
            isFlipped: true
        }
    }
    ColumnLayout {
        Layout.alignment: Qt.AlignTop
        Repeater {
            model: 6
            SelectListOption {}
        }
    }
}
