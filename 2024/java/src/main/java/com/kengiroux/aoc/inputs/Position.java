package com.kengiroux.aoc.inputs;

import java.util.ArrayList;
import java.util.List;

public record Position(int row, int col) {

    public Position next(final PositionDirection direction) {
        return new Position(row + direction.offsetRow(), col + direction.offsetCol());
    }

    public List<Position> adjacentPositions(
            int minRow, int maxRow, int minCol, int maxCol
    ) {
        final List<Position> adjacentPositions = new ArrayList<>();

        for (int i = row - 1; i <= row + 1; i++) {
            for (int j = col - 1; j <= col + 1; j++) {
                if (minRow <= i && i <= maxRow && minCol <= j && j <= maxCol) {
                    final Position newPosition = new Position(i, j);
                    if (!equals(newPosition)) {
                        adjacentPositions.add(newPosition);
                    }
                }
            }
        }

        return adjacentPositions;
    }
}
