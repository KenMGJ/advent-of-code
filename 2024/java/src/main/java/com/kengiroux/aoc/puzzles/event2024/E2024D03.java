package com.kengiroux.aoc.puzzles.event2024;

import com.kengiroux.aoc.inputs.PuzzleInput;
import com.kengiroux.aoc.puzzles.Puzzle;
import com.kengiroux.aoc.puzzles.PuzzleDate;
import com.kengiroux.aoc.puzzles.PuzzleDay;
import com.kengiroux.aoc.puzzles.PuzzleYear;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.lang.invoke.MethodHandles;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class E2024D03 extends Puzzle {

    private static final Logger LOGGER = LogManager.getLogger(MethodHandles.lookup().lookupClass());

    public static final PuzzleDate DATE = new PuzzleDate(PuzzleYear.YEAR_2024, PuzzleDay.DAY_03);

    private static final Pattern MUL_PATTERN = Pattern.compile("mul\\(\\d+,\\d+\\)");
    private static final Pattern P2_PATTERN = Pattern.compile("mul\\(\\d+,\\d+\\)|do\\(\\)|don't\\(\\)");
    private static final Pattern DIGITS_PATTERN = Pattern.compile("\\d+");

    public E2024D03() {
        super(DATE);
    }

    @Override
    public String part1(final PuzzleInput input) {
        int sum = 0;

        for (String mem : input.lines()) {
            final Matcher matcher = MUL_PATTERN.matcher(mem);
            while (matcher.find()) {
                final String match = matcher.group();
                sum += multiply(match);
            }
        }

        return String.valueOf(sum);
    }

    @Override
    public String part2(final PuzzleInput input) {
        int sum = 0;
        boolean mul = true;

        for (String mem : input.lines()) {
            final Matcher matcher = P2_PATTERN.matcher(mem);

            while (matcher.find()) {
                final String match = matcher.group();
                switch (match) {
                    case "do()" -> mul = true;
                    case "don't()" -> mul = false;
                    default -> sum += mul ? multiply(match) : 0;
                }
            }
        }

        return String.valueOf(sum);
    }

    private int multiply(final String value) {
        final Matcher numMatcher = DIGITS_PATTERN.matcher(value);
        int val = 1;
        while (numMatcher.find()) {
            final int num = Integer.parseInt(numMatcher.group());
            val *= num;
        }
        return val;
    }
}
