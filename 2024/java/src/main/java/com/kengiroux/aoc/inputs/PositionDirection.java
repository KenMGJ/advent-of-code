package com.kengiroux.aoc.inputs;

public enum PositionDirection {
    UP_LEFT(-1, -1),
    UP(-1, 0),
    UP_RIGHT(-1, 1),
    LEFT(0, -1),
    RIGHT(0, 1),
    DOWN_LEFT(1, -1),
    DOWN(1, 0),
    DOWN_RIGHT(1, 1);

    final int offsetRow;
    final int offsetCol;

    PositionDirection(int offsetRow, int offsetCol) {
        this.offsetRow = offsetRow;
        this.offsetCol = offsetCol;
    }

    public int offsetRow() {
        return offsetRow;
    }

    public int offsetCol() {
        return offsetCol;
    }
}
