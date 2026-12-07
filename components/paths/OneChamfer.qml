import QtQuick.Shapes
import QtQuick

ShapePath {
    id: layer

    property real xLen: 300
    property real yLen: 50
    property real chamfer: 20
    property string backfill: "#CC0E0E17"
    property string borderColor: "#F75049"
    property real borderWidth: 0

    // To flip path at center on shape's Y-axis
    property bool isFlipped: false
    // offsets the shape if flipped
    property real sX: isFlipped ? xLen : 0
    property real eX: isFlipped ? 0 : xLen
    property real cX: isFlipped ? chamfer : xLen - chamfer

    strokeWidth: borderWidth
    strokeColor: borderColor
    fillColor: backfill
    joinStyle: ShapePath.MiterJoin

    startX: layer.sX
    startY: 0

    PathLine {
        x: layer.eX
        y: 0
    }
    PathLine {
        x: layer.eX
        y: layer.yLen - layer.chamfer
    }
    PathLine {
        x: layer.cX
        y: layer.yLen
    }
    PathLine {
        x: layer.sX
        y: layer.yLen
    }
    PathLine {
        x: layer.sX
        y: 0
    }
}
