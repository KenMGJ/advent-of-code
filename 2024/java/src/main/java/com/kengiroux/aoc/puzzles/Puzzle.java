package com.kengiroux.aoc.puzzles;

import org.apache.commons.io.FileUtils;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.io.File;
import java.io.IOException;
import java.lang.invoke.MethodHandles;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.List;

public abstract class Puzzle {

    private static final Logger LOGGER = LogManager.getLogger(MethodHandles.lookup().lookupClass());

    private static final String BASE_DIR = "/Users/kgiroux/repos/advent-of-code-2024/input";

    protected static final String NOT_IMPLEMENTED_ANSWER = String.valueOf(-1);

    public record Answer(String part1, String part2) { }

    private final PuzzleDate date;

    public Puzzle(PuzzleDate date) {
        this.date = date;
    }

    public Answer run() {

        final List<String> lines;
        try {
            lines = FileUtils.readLines(
                    new File(BASE_DIR + "/" + date.fileName()),
                    Charset.defaultCharset()
            );
        } catch (IOException ex) {
            throw new RuntimeException(ex);
        }

        return new Answer(
                part1(new ArrayList<>(lines)),
                part2(new ArrayList<>(lines))
        );
    }

    abstract protected String part1(List<String> lines);

    abstract protected String part2(List<String> lines);

}
