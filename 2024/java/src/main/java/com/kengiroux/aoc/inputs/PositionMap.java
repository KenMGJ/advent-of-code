package com.kengiroux.aoc.inputs;

import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

public record PositionMap(
        Map<Position, String> map,
        int rows,
        int columns
) {

    public static PositionMap fromChars(final char[][] chars) {
        final Map<Position, String> map = new HashMap<>();

        final int rows = chars.length;
        final int columns = chars[0].length;

        for (int i = 0; i < rows; i++) {
            final char[] c = chars[i];
            for (int j = 0; j < columns; j++) {
                map.put(
                        new Position(i, j),
                        String.valueOf(c[j])
                );
            }
        }

        return new PositionMap(
                Collections.unmodifiableMap(map),
                rows,
                columns
        );
    }
}
