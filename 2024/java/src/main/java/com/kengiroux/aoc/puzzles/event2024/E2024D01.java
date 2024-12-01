package com.kengiroux.aoc.puzzles.event2024;

import com.kengiroux.aoc.puzzles.Puzzle;
import com.kengiroux.aoc.puzzles.PuzzleDate;
import com.kengiroux.aoc.puzzles.PuzzleDay;
import com.kengiroux.aoc.puzzles.PuzzleYear;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.lang.invoke.MethodHandles;
import java.util.List;

public class E2024D01 extends Puzzle {

    private static final Logger LOGGER = LogManager.getLogger(MethodHandles.lookup().lookupClass());

    public static final PuzzleDate DATE = new PuzzleDate(PuzzleYear.YEAR_2024, PuzzleDay.DAY_01);

    public E2024D01() {
        super(DATE);
    }

    @Override
    public String part1(final List<String> lines) {
        return Puzzle.NOT_IMPLEMENTED_ANSWER;
    }

    @Override
    public String part2(final List<String> lines) {
        return Puzzle.NOT_IMPLEMENTED_ANSWER;
    }
}
