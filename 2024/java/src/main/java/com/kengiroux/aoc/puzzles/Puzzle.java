package com.kengiroux.aoc.puzzles;

import com.kengiroux.aoc.inputs.PuzzleInput;

import java.io.File;

public abstract class Puzzle {

    private static final String BASE_DIR = "/Users/kgiroux/repos/advent-of-code-2024/input";

    protected static final String NOT_IMPLEMENTED_ANSWER = String.valueOf(-1);

    public record Answer(String part1, String part2) { }

    private final PuzzleDate date;

    public Puzzle(PuzzleDate date) {
        this.date = date;
    }

    public Answer run() {

        final PuzzleInput input = new PuzzleInput(
                new File(BASE_DIR + "/" + date.fileName())
        );

        return new Answer(part1(input), part2(input));
    }

    abstract protected String part1(PuzzleInput input);

    abstract protected String part2(PuzzleInput input);

}
