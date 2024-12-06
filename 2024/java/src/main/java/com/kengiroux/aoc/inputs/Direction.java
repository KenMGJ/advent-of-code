package com.kengiroux.aoc.inputs;

public enum Direction {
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

    Direction(int offsetRow, int offsetCol) {
        this.offsetRow = offsetRow;
        this.offsetCol = offsetCol;
    }

    public int offsetRow() {
        return offsetRow;
    }

    public int offsetCol() {
        return offsetCol;
    }

    public Direction turnRight() {
        return switch (this) {
            case UP_LEFT -> UP_RIGHT;
            case UP -> RIGHT;
            case UP_RIGHT -> DOWN_RIGHT;
            case RIGHT -> DOWN;
            case DOWN_RIGHT -> DOWN_LEFT;
            case DOWN -> LEFT;
            case DOWN_LEFT -> UP_LEFT;
            case LEFT -> UP;
        };
    }
}
