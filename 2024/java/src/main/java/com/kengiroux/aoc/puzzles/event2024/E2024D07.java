package com.kengiroux.aoc.puzzles.event2024;

import com.kengiroux.aoc.inputs.PuzzleInput;
import com.kengiroux.aoc.puzzles.Puzzle;
import com.kengiroux.aoc.puzzles.PuzzleDate;
import com.kengiroux.aoc.puzzles.PuzzleDay;
import com.kengiroux.aoc.puzzles.PuzzleYear;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.lang.invoke.MethodHandles;
import java.math.BigInteger;
import java.util.*;
import java.util.regex.Pattern;

public class E2024D07 extends Puzzle {

    private static final Logger LOGGER = LogManager.getLogger(MethodHandles.lookup().lookupClass());

    public static final PuzzleDate DATE = new PuzzleDate(PuzzleYear.YEAR_2024, PuzzleDay.DAY_07);

    private static final Pattern LINE_PATTERN = Pattern.compile("^(\\d+):\\s(.*)$");

    public E2024D07() {
        super(DATE);
    }

    @Override
    public String part1(final PuzzleInput input) {
        return process(input, false);
    }

    @Override
    public String part2(final PuzzleInput input) {
        return process(input, true);
    }

    private String process(final PuzzleInput input, final boolean withConcatOperator) {
        final List<Input> inputs =parseInput(input);

        BigInteger sum = BigInteger.ZERO;
        for (var i : inputs) {
            final Set<BigInteger> set = new HashSet<>();
            calculate(i.eq, set, i.eq.get(0), 1, withConcatOperator);

            if (set.contains(i.val)) {
                sum = sum.add(i.val);
            }
        }

        return String.valueOf(sum);
    }

    private void calculate(
            final List<BigInteger> eq,
            final Set<BigInteger> values,
            final BigInteger currentValue,
            final int position,
            final boolean withConcatOperator
    ) {
        if (position == eq.size()) {
            values.add(currentValue);
        } else {
            calculate(eq, values, currentValue.add(eq.get(position)), position + 1, withConcatOperator);
            calculate(eq, values, currentValue.multiply(eq.get(position)), position + 1, withConcatOperator);

            if (withConcatOperator) {
                final String nextVal = String.format("%s%s", currentValue, eq.get(position));
                calculate(eq, values, new BigInteger(nextVal), position + 1, withConcatOperator);
            }
        }
    }

    private record Input(BigInteger val, List<BigInteger> eq) {}

    private List<Input> parseInput(final PuzzleInput input) {

        final var lines = input.lines(LINE_PATTERN, 2);

        final List<Input> inputs = new ArrayList<>();

        for (var line : lines) {

            final List<String> eqStrings = Arrays.asList(line[1].split("\\s+"));
            final List<BigInteger> eq = new ArrayList<>();

            eqStrings.forEach(s -> eq.add(new BigInteger(s)));

            inputs.add(new Input(new BigInteger(line[0]), eq));
        }

        return inputs;
    }
}
