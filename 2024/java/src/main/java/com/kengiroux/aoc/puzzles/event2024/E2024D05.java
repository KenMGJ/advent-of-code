package com.kengiroux.aoc.puzzles.event2024;

import com.kengiroux.aoc.inputs.PuzzleInput;
import com.kengiroux.aoc.puzzles.Puzzle;
import com.kengiroux.aoc.puzzles.PuzzleDate;
import com.kengiroux.aoc.puzzles.PuzzleDay;
import com.kengiroux.aoc.puzzles.PuzzleYear;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.lang.invoke.MethodHandles;
import java.util.*;
import java.util.stream.Collectors;
import java.util.stream.Stream;

public class E2024D05 extends Puzzle {

    private static final Logger LOGGER = LogManager.getLogger(MethodHandles.lookup().lookupClass());

    public static final PuzzleDate DATE = new PuzzleDate(PuzzleYear.YEAR_2024, PuzzleDay.DAY_05);

    public E2024D05() {
        super(DATE);
    }

    @Override
    public String part1(final PuzzleInput input) {

        final var parts = input.linesWithParts();
        LOGGER.info("parts: {}", parts);

        final Map<Integer, Rule> rules = rules(parts.get(0));
        LOGGER.info("rules: {}", rules);

        final List<List<Integer>> updates = updates(parts.get(1));
        LOGGER.info("updates: {}", updates);

        final Split split = process(rules, updates);

        int middles = 0;
        for (var update : split.good) {
            middles += update.get(update.size() / 2);
        }

        return String.valueOf(middles);
    }

    @Override
    public String part2(final PuzzleInput input) {

        final var parts = input.linesWithParts();
        final Map<Integer, Rule> rules = rules(parts.get(0));
        final List<List<Integer>> updates = updates(parts.get(1));
        final Split split = process(rules, updates);

        int middles = 0;

        final List<List<Integer>> bads = split.bad;
        for (var bad : bads) {

            final Set<Integer> pages = new HashSet<>(bad);
            LOGGER.info("pages: {}", pages);

            final Map<Integer, Set<Integer>> newRules = new HashMap<>();
            for (var page : pages) {
                final Set<Integer> newBefore = rules.get(page).before.stream()
                        .filter(pages::contains)
                        .collect(Collectors.toSet());

                newRules.put(page, newBefore);
            }
            LOGGER.info("newRules: {}", newRules);

            final List<Integer> good = new ArrayList<>();
            final Set<Integer> keys = new HashSet<>(newRules.keySet());

            for (int i = 0; i < keys.size(); i++) {
                for (var r : keys) {
                    if (newRules.get(r).size() == i) {
                        good.add(r);
                    }
                }
            }
            LOGGER.info("good: {}", good);

            middles += good.get(good.size() / 2);
        }

        return String.valueOf(middles);
    }

    private record Rule(Set<Integer> before, Set<Integer> after) {}

    private Map<Integer, Rule> rules(final List<String> input) {
        final Map<Integer, Rule> rules = new HashMap<>();

        for (var line : input) {

            int idx = line.indexOf('|');
            final int left = Integer.parseInt(line.substring(0, idx));
            final int right = Integer.parseInt(line.substring(idx + 1));

            if (!rules.containsKey(left)) {
                rules.put(left, new Rule(new HashSet<>(), new HashSet<>()));
            }
            rules.get(left).after.add(right);

            if (!rules.containsKey(right)) {
                rules.put(right, new Rule(new HashSet<>(), new HashSet<>()));
            }
            rules.get(right).before.add(left);
        }

        return rules;
    }

    final List<List<Integer>> updates(final List<String> input) {
        final List<List<Integer>> updates = new ArrayList<>();

        for (var line : input) {
            updates.add(
                    Stream.of(line.split(","))
                            .map(Integer::parseInt)
                            .toList()
            );
        }

        return updates;
    }

    private record Split(List<List<Integer>> good, List<List<Integer>> bad) {}

    private Split process(final Map<Integer, Rule> rules, final List<List<Integer>> updates) {

        final List<List<Integer>> good = new ArrayList<>();
        final List<List<Integer>> bad = new ArrayList<>();

        for (var update : updates) {
            boolean correct = true;

            final Set<Integer> seen = new HashSet<>();
            for (var page : update) {
                final var rule = rules.get(page);
                final var after = rule.after;

                for (var s : seen) {
                    if (after.contains(s)) {
                        correct = false;
                        break;
                    }
                }
                if (!correct) {
                    break;
                }

                seen.add(page);
            }

            if (correct) {
                good.add(update);
            } else {
                bad.add(update);
            }
        }

        return new Split(good, bad);
    }
}
