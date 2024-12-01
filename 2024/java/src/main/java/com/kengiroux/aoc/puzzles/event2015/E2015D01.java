package com.kengiroux.aoc.puzzles.event2015;

import com.kengiroux.aoc.inputs.PuzzleInput;
import com.kengiroux.aoc.puzzles.Puzzle;
import com.kengiroux.aoc.puzzles.PuzzleDate;
import com.kengiroux.aoc.puzzles.PuzzleDay;
import com.kengiroux.aoc.puzzles.PuzzleYear;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.lang.invoke.MethodHandles;
import java.util.List;

public class E2015D01 extends Puzzle {

    private static final Logger LOGGER = LogManager.getLogger(MethodHandles.lookup().lookupClass());

    public static final PuzzleDate DATE = new PuzzleDate(PuzzleYear.YEAR_2015, PuzzleDay.DAY_01);

    public E2015D01() {
        super(DATE);
    }

    @Override
    public String part1(final PuzzleInput input) {
        final List<String> lines = input.lines();

        int floor = 0;
        for (String line : lines) {
            for (char c : line.toCharArray()) {
                switch (c) {
                    case '(' -> floor++;
                    case ')' -> floor--;
                }
            }
        }

        return String.valueOf(floor);
    }

    @Override
    public String part2(final PuzzleInput input) {
        final List<String> lines = input.lines();

        int floor = 0;
        int count = 0;
        for (String line : lines) {
            for (char c : line.toCharArray()) {
                count++;
                switch (c) {
                    case '(' -> floor++;
                    case ')' -> floor--;
                }
                if (floor == -1) {
                    break;
                }
            }
        }

        return String.valueOf(count);
    }
}
