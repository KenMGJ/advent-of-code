package com.kengiroux.aoc.puzzles.event2024;

import com.kengiroux.aoc.inputs.Position;
import com.kengiroux.aoc.inputs.PositionDirection;
import com.kengiroux.aoc.inputs.PositionMap;
import com.kengiroux.aoc.inputs.PuzzleInput;
import com.kengiroux.aoc.puzzles.Puzzle;
import com.kengiroux.aoc.puzzles.PuzzleDate;
import com.kengiroux.aoc.puzzles.PuzzleDay;
import com.kengiroux.aoc.puzzles.PuzzleYear;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.lang.invoke.MethodHandles;
import java.util.Map;

public class E2024D04 extends Puzzle {

    private static final Logger LOGGER = LogManager.getLogger(MethodHandles.lookup().lookupClass());

    public static final PuzzleDate DATE = new PuzzleDate(PuzzleYear.YEAR_2024, PuzzleDay.DAY_04);

    private static final String XMAS = "XMAS";
    private static final String MAS = "MAS";

    public E2024D04() {
        super(DATE);
    }

    @Override
    public String part1(final PuzzleInput input) {

        final PositionMap posMap = input.toPositionMap();
        final Map<Position, String> map = posMap.map();

        int sum = 0;

        for (int row = 0; row < posMap.rows(); row++) {
            for (int col = 0; col < posMap.columns(); col++) {

                final var pos = new Position(row, col);

                for (var dir : PositionDirection.values()) {
                    if (isXmasFound(map, pos, dir)) {
                        sum++;
                    }
                }
            }
        }

        return String.valueOf(sum);
    }

    private boolean isXmasFound(
            final Map<Position, String> map,
            final Position start,
            final PositionDirection direction
            ) {

        final String s0 = map.get(start);

        final Position p1 = start.next(direction);
        final String pos1 = map.get(p1);

        final Position p2 = p1.next(direction);
        final String pos2 = map.get(p2);

        final Position p3 = p2.next(direction);
        final String pos3 = map.get(p3);

        return s0 != null && pos1 != null && pos2 != null && pos3 != null
                && XMAS.equals(s0 + pos1 + pos2 + pos3);
    }

    @Override
    public String part2(final PuzzleInput input) {
        final PositionMap posMap = input.toPositionMap();
        final Map<Position, String> map = posMap.map();

        int sum = 0;

        for (int row = 0; row < posMap.rows(); row++) {
            for (int col = 0; col < posMap.columns(); col++) {
                final var pos = new Position(row, col);
                if (isXMasFound(map, pos)) {
                    sum++;
                }
            }
        }

        return String.valueOf(sum);
    }

    private boolean isXMasFound(
            final Map<Position, String> map,
            final Position start
    ) {

        final String s0 = map.get(start);

        final Position p1 = start.next(PositionDirection.UP_LEFT);
        final String pos1 = map.get(p1);

        final Position p2 = start.next(PositionDirection.DOWN_RIGHT);
        final String pos2 = map.get(p2);

        final Position p3 = start.next(PositionDirection.UP_RIGHT);
        final String pos3 = map.get(p3);

        final Position p4 = start.next(PositionDirection.DOWN_LEFT);
        final String pos4 = map.get(p4);

        return s0 != null && pos1 != null && pos2 != null && pos3 != null && pos4 != null
                && (MAS.equals(pos1 + s0 + pos2) || MAS.equals(pos2 + s0 + pos1))
                && (MAS.equals(pos3 + s0 + pos4) || MAS.equals(pos4 + s0 + pos3));
    }
}
