package com.kengiroux.aoc.puzzles.event2024;

import com.kengiroux.aoc.inputs.PuzzleInput;
import com.kengiroux.aoc.puzzles.Puzzle;
import com.kengiroux.aoc.puzzles.PuzzleDate;
import com.kengiroux.aoc.puzzles.PuzzleDay;
import com.kengiroux.aoc.puzzles.PuzzleYear;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.lang.invoke.MethodHandles;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Pattern;

public class E2024D01 extends Puzzle {

    private static final Logger LOGGER = LogManager.getLogger(MethodHandles.lookup().lookupClass());

    public static final PuzzleDate DATE = new PuzzleDate(PuzzleYear.YEAR_2024, PuzzleDay.DAY_01);

    private static final String INPUT_PATTERN = "^(\\d+)\\s+(\\d+)";
    private static final Pattern PATTERN = Pattern.compile(INPUT_PATTERN);

    public E2024D01() {
        super(DATE);
    }

    @Override
    public String part1(final PuzzleInput input) {

        final List<int[]> lines = input.linesOfInt(PATTERN, 2);

        final int size = lines.size();
        final int[] leftList = new int[size];
        final int[] rightList = new int[size];

        int i = 0;
        for (int[] line : lines) {
            leftList[i] = line[0];
            rightList[i] = line[1];
            i++;
        }

        Arrays.sort(leftList);
        Arrays.sort(rightList);

        int distance = 0;
        for (int j = 0; j < size; j++) {
            distance += Math.abs(leftList[j] - rightList[j]);
        }

        return String.valueOf(distance);
    }

    @Override
    public String part2(final PuzzleInput input) {

        final List<int[]> lines = input.linesOfInt(PATTERN, 2);

        final int size = lines.size();
        final int[] leftList = new int[size];
        final Map<Integer, Integer> counts = new HashMap<>();

        int i = 0;
        for (int[] line : lines) {
            leftList[i] = line[0];
            int key = line[1];
            if (counts.containsKey(key)) {
                counts.put(key, counts.get(key) + 1);
            } else {
                counts.put(key, 1);
            }
            i++;
        }

        int similarity = 0;
        for (int j = 0; j < size; j++) {
            final int value = leftList[j];
            final int count = counts.getOrDefault(value, 0);
            similarity += value * count;
        }

        return String.valueOf(similarity);
    }
}
