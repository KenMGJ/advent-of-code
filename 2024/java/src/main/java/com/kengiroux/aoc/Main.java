package com.kengiroux.aoc;

import com.kengiroux.aoc.puzzles.Puzzle;
import com.kengiroux.aoc.puzzles.PuzzleDate;
import com.kengiroux.aoc.puzzles.PuzzleFactory;
import org.apache.commons.cli.*;

import java.time.LocalDate;

public class Main {
    public static void main(String[] args) {

        final CommandLine commandLine = parse(args);

        final LocalDate now = LocalDate.now();
        final int year = commandLine.hasOption('y')
                ? Integer.parseInt(commandLine.getOptionValue('y'))
                : now.getYear();

        final int day = commandLine.hasOption('d')
                ? Integer.parseInt(commandLine.getOptionValue('d'))
                : now.getDayOfMonth();

        final PuzzleDate date = PuzzleDate.of(year, day);

        final Puzzle puzzle = PuzzleFactory.getPuzzle(date);
        System.out.println(puzzle.run());
    }

    private static Options buildOptions() {
        final Options options = new Options();
        options.addOption("y", "year", true, "year");
        options.addOption("d", "day", true, "day");

        return options;
    }

    private static CommandLine parse(final String[] args) {
        final Options options = buildOptions();

        CommandLineParser parser = new DefaultParser();
        try {
            return parser.parse(options, args);
        } catch (final ParseException ex) {
            throw new RuntimeException(ex);
        }
    }
}
