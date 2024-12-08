package com.kengiroux.aoc.puzzles.event2024;

import com.kengiroux.aoc.inputs.Position;
import com.kengiroux.aoc.inputs.PuzzleInput;
import com.kengiroux.aoc.puzzles.Puzzle;
import com.kengiroux.aoc.puzzles.PuzzleDate;
import com.kengiroux.aoc.puzzles.PuzzleDay;
import com.kengiroux.aoc.puzzles.PuzzleYear;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.lang.invoke.MethodHandles;
import java.util.*;

public class E2024D08 extends Puzzle {

    private static final Logger LOGGER = LogManager.getLogger(MethodHandles.lookup().lookupClass());

    public static final PuzzleDate DATE = new PuzzleDate(PuzzleYear.YEAR_2024, PuzzleDay.DAY_08);

    public E2024D08() {
        super(DATE);
    };

    @Override
    public String part1(final PuzzleInput input) {

        final var antiNodes = parseInput(input, true);

        return String.valueOf(antiNodes);
    }

    @Override
    public String part2(final PuzzleInput input) {

        final var antiNodes = parseInput(input, false);

        return String.valueOf(antiNodes);
    }

    private int parseInput(final PuzzleInput input, final boolean part1) {

        final var positionMap = input.toPositionMap();
        final int rows = positionMap.rows();
        final int columns = positionMap.columns();
        LOGGER.info("rows: {}, columns: {}", rows, columns);

        final var map = positionMap.map();
        LOGGER.info("map: {}", map);

        final Map<String, List<Position>> antennas = new HashMap<>();
        for (var m : map.entrySet()) {
            final var value = m.getValue();
            if (!".".equals(value)) {
                if (!antennas.containsKey(value)) {
                    antennas.put(value, new ArrayList<>());
                }
                antennas.get(value).add(m.getKey());
            }
        }

        return part1 ? part1(rows, columns, antennas) : part2(rows, columns, antennas);
    }

    private int part1(
            final int rows,
            final int columns,
            final Map<String, List<Position>> antennas
    ) {
        final Set<Position> antiNodes = new HashSet<>();

        for (var entry : antennas.entrySet()) {
            final List<Position> positions = entry.getValue();

            for (int i = 0; i < positions.size() - 1; i++) {
                for (int j = i + 1; j < positions.size(); j++) {
                    final Position p0 = positions.get(i);
                    final Position p1 = positions.get(j);

                    final int r0 = p0.row();
                    final int r1 = p1.row();
                    final int rise = r0 - r1;
                    final int c0 = p0.col();
                    final int c1 = p1.col();
                    final int run = c0 - c1;

                    final Position np0 = new Position(r0 + rise, c0 + run);
                    if (isAntiNodePosition(rows, columns, p0, p1, np0)) {
                        antiNodes.add(np0);
                    }

                    final Position np1 = new Position(r0 - rise, c0 - run);
                    if (isAntiNodePosition(rows, columns, p0, p1, np1)) {
                        antiNodes.add(np1);
                    }

                    final Position np2 = new Position(r1 + rise, c1 + run);
                    if (isAntiNodePosition(rows, columns, p0, p1, np2)) {
                        antiNodes.add(np2);
                    }

                    final Position np3 = new Position(r1 - rise, c1 - run);
                    if (isAntiNodePosition(rows, columns, p0, p1, np3)) {
                        antiNodes.add(np3);
                    }
                }
            }
        }

        return antiNodes.size();
    }

    private int part2(
            final int rows,
            final int columns,
            final Map<String, List<Position>> antennas
    ) {
        final Set<Position> antiNodes = new HashSet<>();

        for (var entry : antennas.entrySet()) {
            final List<Position> positions = entry.getValue();

            for (int i = 0; i < positions.size() - 1; i++) {
                for (int j = i + 1; j < positions.size(); j++) {
                    final Position p0 = positions.get(i);
                    final Position p1 = positions.get(j);

                    final int r0 = p0.row();
                    final int r1 = p1.row();
                    final int rise = r0 - r1;
                    final int c0 = p0.col();
                    final int c1 = p1.col();
                    final int run = c0 - c1;

                    antiNodes.add(p0);
                    antiNodes.add(p1);

                    var newPosition = new Position(r0 - rise, c0 - run);
                    while (isPossibleAntiNodePosition(rows, columns, newPosition)) {
                        antiNodes.add(newPosition);
                        newPosition = new Position(newPosition.row() - rise, newPosition.col() - run);
                    }

                    newPosition = new Position(r0 + rise, c0 + run);
                    while (isPossibleAntiNodePosition(rows, columns, newPosition)) {
                        antiNodes.add(newPosition);
                        newPosition = new Position(newPosition.row() + rise, newPosition.col() + run);
                    }
                }
            }
        }

        LOGGER.info("antiNodes: {}", antiNodes);
        return antiNodes.size();
    }

    private boolean isAntiNodePosition(
            final int rows,
            final int columns,
            final Position antennaPosition0,
            final Position antennaPosition1,
            final Position possibleAntinodePosition
    ) {
        return isNotAntennaPosition(antennaPosition0, antennaPosition1, possibleAntinodePosition)
                && isPossibleAntiNodePosition(rows, columns, possibleAntinodePosition);
    }

    private boolean isPossibleAntiNodePosition(
            final int rows,
            final int columns,
            final Position possibleAntinodePosition
    ) {
        return possibleAntinodePosition.row() >= 0
                && possibleAntinodePosition.row() < rows
                && possibleAntinodePosition.col() >= 0
                && possibleAntinodePosition.col() < columns;
    }

    private boolean isNotAntennaPosition(
            final Position antennaPosition0,
            final Position antennaPosition1,
            final Position possibleAntinodePosition
    ) {
        return !antennaPosition0.equals(possibleAntinodePosition)
                && !antennaPosition1.equals(possibleAntinodePosition);
    }
}
