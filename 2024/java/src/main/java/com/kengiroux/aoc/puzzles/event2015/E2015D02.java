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

public class E2015D02 extends Puzzle {

    private static final Logger LOGGER = LogManager.getLogger(MethodHandles.lookup().lookupClass());

    public static final PuzzleDate DATE = new PuzzleDate(PuzzleYear.YEAR_2015, PuzzleDay.DAY_02);

    public E2015D02() {
        super(DATE);
    }

    @Override
    protected String part1(final PuzzleInput input) {
        final List<String> lines = input.lines();

        int total = 0;

        for (String line : lines) {
            final String[] parts = line.split("x");
            final int l = Integer.parseInt(parts[0]);
            final int w = Integer.parseInt(parts[1]);
            final int h = Integer.parseInt(parts[2]);
            final int s0 = (l * w);
            final int s1 = (w * h);
            final int s2 = (h * l);
            total += (2 * s0) + (2 * s1) + (2 * s2) + Math.min(Math.min(s0, s1), s2);
        }

        return String.valueOf(total);
    }

    @Override
    protected String part2(final PuzzleInput input) {
        final List<String> lines = input.lines();

        int total = 0;

        for (String line : lines) {
            final String[] parts = line.split("x");
            final int l = Integer.parseInt(parts[0]);
            final int w = Integer.parseInt(parts[1]);
            final int h = Integer.parseInt(parts[2]);
            total += (2 * l) + (2 * w) + (2 * h) - (2 * Math.max(Math.max(l, w), h)) + (l * w * h);
        }

        return String.valueOf(total);
    }
}
