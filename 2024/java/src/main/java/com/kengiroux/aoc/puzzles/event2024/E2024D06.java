package com.kengiroux.aoc.puzzles.event2024;

import com.kengiroux.aoc.inputs.Position;
import com.kengiroux.aoc.inputs.Direction;
import com.kengiroux.aoc.inputs.PositionDirectionPair;
import com.kengiroux.aoc.inputs.PuzzleInput;
import com.kengiroux.aoc.puzzles.Puzzle;
import com.kengiroux.aoc.puzzles.PuzzleDate;
import com.kengiroux.aoc.puzzles.PuzzleDay;
import com.kengiroux.aoc.puzzles.PuzzleYear;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.lang.invoke.MethodHandles;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

public class E2024D06 extends Puzzle {

    private static final Logger LOGGER = LogManager.getLogger(MethodHandles.lookup().lookupClass());

    public static final PuzzleDate DATE = new PuzzleDate(PuzzleYear.YEAR_2024, PuzzleDay.DAY_06);

    public E2024D06() {
        super(DATE);
    }

    private static final Set<String> GUARDS = Set.of("^", ">", "v", "<");

    @Override
    public String part1(final PuzzleInput input) {

        final var positionMap = input.toPositionMap();
        final var map = positionMap.map();
        final var rows = positionMap.rows();
        final var columns = positionMap.columns();

        final var guard = map.entrySet().stream()
                .filter(e -> GUARDS.contains(e.getValue()))
                .findFirst()
                .orElseThrow(RuntimeException::new);

        Position pos = guard.getKey();
        Direction dir = switch (guard.getValue()) {
            case "^" -> Direction.UP;
            case ">" -> Direction.RIGHT;
            case "v" -> Direction.DOWN;
            case "<" -> Direction.LEFT;
            default -> throw new RuntimeException("unexpected character: " + guard.getValue());
        };

        return String.valueOf(calculatePath(map, rows, columns, pos, dir));
    }

    private int calculatePath(
            final Map<Position, String> map,
            final int rows,
            final int columns,
            final Position startingPosition,
            final Direction startingDirection
    ) {

        final Set<Position> visited = new HashSet<>();

        Position pos = startingPosition;
        Direction dir = startingDirection;

        final Map<Position, Set<PositionDirectionPair>> cameFrom = new HashMap<>();

        while (
                (0 <= pos.row() && pos.row() < rows)
                        && (0 <= pos.col() && pos.col() < columns)
        ) {
            visited.add(pos);

            Position next = pos.next(dir);
            final PositionDirectionPair pair = new PositionDirectionPair(pos, dir);
            if (cameFrom.containsKey(next)) {
                if (cameFrom.get(next).contains(pair)) {
                    return -1;
                } else {
                    cameFrom.get(next).add(pair);
                }
            }  else {
                final Set<PositionDirectionPair> newSet = new HashSet<>();
                newSet.add(pair);
                cameFrom.put(next, newSet);
            }

            while ("#".equals(map.getOrDefault(next, "*"))) {
                dir = dir.turnRight();
                next = pos.next(dir);
            }

            pos = next;
        }

        return visited.size();
    }

    @Override
    public String part2(final PuzzleInput input) {

        final var positionMap = input.toPositionMap();
        final var map = positionMap.map();
        final var rows = positionMap.rows();
        final var columns = positionMap.columns();

        final var guard = map.entrySet().stream()
                .filter(e -> GUARDS.contains(e.getValue()))
                .findFirst()
                .orElseThrow(RuntimeException::new);

        Position pos = guard.getKey();
        Direction dir = switch (guard.getValue()) {
            case "^" -> Direction.UP;
            case ">" -> Direction.RIGHT;
            case "v" -> Direction.DOWN;
            case "<" -> Direction.LEFT;
            default -> throw new RuntimeException("unexpected character: " + guard.getValue());
        };

        int count = 0;
        for (int i = 0; i < rows; i++) {
            for (int j = 0; j < columns; j++) {
                final var obs = new Position(i, j);
                if (pos.equals(obs)) {
                    continue;
                }

                final var m = map.get(obs);
                if (!".".equals(m)) {
                    continue;
                }

                final var newMap = new HashMap<>(map);
                newMap.put(obs, "#");

                final var val = calculatePath(newMap, rows, columns, pos, dir);
                if (val == -1) {
                    count++;
                }
            }
        }

        return String.valueOf(count);
    }
}
