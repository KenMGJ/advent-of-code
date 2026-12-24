package com.kengiroux.aoc.puzzles.event2015;

import com.kengiroux.aoc.inputs.PuzzleInput;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;

import static org.junit.jupiter.api.Assertions.assertEquals;

public class E2015D02Test {

    E2015D02 e2015D02 = new E2015D02();

    @ParameterizedTest
    @CsvSource({"2x3x4,58", "1x1x10,43"})
    void testPart1(String input, String expected) {
        assertEquals(expected, e2015D02.part1(new PuzzleInput(input)));
    }

    @ParameterizedTest
    @CsvSource({"2x3x4,34", "1x1x10,14"})
    void testPart2(String input, String expected) {
        assertEquals(expected, e2015D02.part2(new PuzzleInput(input)));
    }
}
