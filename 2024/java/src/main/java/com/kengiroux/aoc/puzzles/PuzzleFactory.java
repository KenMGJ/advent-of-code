package com.kengiroux.aoc.puzzles;

import com.kengiroux.aoc.puzzles.event2015.E2015D01;
import com.kengiroux.aoc.puzzles.event2015.E2015D02;
import com.kengiroux.aoc.puzzles.event2024.E2024D01;
import com.kengiroux.aoc.puzzles.event2024.E2024D02;
import com.kengiroux.aoc.puzzles.event2024.E2024D03;
import com.kengiroux.aoc.puzzles.event2024.E2024D04;

import java.util.Map;

public class PuzzleFactory {

    private static final Map<PuzzleDate, Class<? extends Puzzle>> PUZZLES = Map.of(
            E2015D01.DATE, E2015D01.class,
            E2015D02.DATE, E2015D02.class,
            E2024D01.DATE, E2024D01.class,
            E2024D02.DATE, E2024D02.class,
            E2024D03.DATE, E2024D03.class,
            E2024D04.DATE, E2024D04.class
    );

    public static Puzzle getPuzzle(final PuzzleDate puzzleDate) {
        final Class<? extends Puzzle> clazz = PUZZLES.get(puzzleDate);

        try {
            return (Puzzle) clazz.getConstructors()[0].newInstance();
        } catch (Exception ex) {
            throw new RuntimeException(ex);
        }
    }
}
