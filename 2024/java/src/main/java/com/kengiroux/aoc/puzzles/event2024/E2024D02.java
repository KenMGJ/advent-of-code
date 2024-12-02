package com.kengiroux.aoc.puzzles.event2024;

import com.kengiroux.aoc.inputs.PuzzleInput;
import com.kengiroux.aoc.puzzles.Puzzle;
import com.kengiroux.aoc.puzzles.PuzzleDate;
import com.kengiroux.aoc.puzzles.PuzzleDay;
import com.kengiroux.aoc.puzzles.PuzzleYear;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.lang.invoke.MethodHandles;
import java.util.List;

public class E2024D02 extends Puzzle {

    private static final Logger LOGGER = LogManager.getLogger(MethodHandles.lookup().lookupClass());

    public static final PuzzleDate DATE = new PuzzleDate(PuzzleYear.YEAR_2024, PuzzleDay.DAY_02);

    public E2024D02() {
        super(DATE);
    }

    @Override
    public String part1(final PuzzleInput input) {

        final List<int[]> lines = input.linesOfInt();
        int countSafe = 0;

        for (int[] line : lines) {
            if (isSafe(line)) {
                countSafe++;
            }
        }

        return String.valueOf(countSafe);
    }

    private boolean isSafe(final int[] level) {
        boolean safe = true;
        boolean inc0 = level[1] - level[0] > 0;
        boolean inc1;
        for (int i = 1; i < level.length; i++) {
            int val = level[i] - level[i - 1];
            inc1 = val > 0;
            int diff = Math.abs(val);
            if (!(inc0 == inc1 && diff >=1 && diff <= 3)) {
                safe = false;
                break;
            }
        }
        return safe;
    }

    @Override
    public String part2(final PuzzleInput input) {

        final List<int[]> lines = input.linesOfInt();
        int countSafe = 0;

        for (int[] line : lines) {
            if (isSafe(line)) {
                countSafe++;
            } else {
                for (int i = 0; i < line.length; i++) {
                    int[] newLevel = without(line, i);
                    if (isSafe(newLevel)) {
                        countSafe++;
                        break;
                    }
                }
            }
        }

        return String.valueOf(countSafe);
    }

    private int[] without(final int[] level, int index) {
        int[] newLevel = new int[level.length-1];
        int j = 0;
        for (int i = 0; i < level.length; i++) {
            if (i != index) {
                newLevel[j] = level[i];
                j++;
            }
        }
        return newLevel;
    }
}
