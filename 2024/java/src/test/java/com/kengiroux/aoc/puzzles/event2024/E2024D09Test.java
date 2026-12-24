package com.kengiroux.aoc.puzzles.event2024;

import com.kengiroux.aoc.inputs.PuzzleInput;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.Arguments;
import org.junit.jupiter.params.provider.MethodSource;

import java.util.stream.Stream;

import static org.junit.jupiter.api.Assertions.assertEquals;

public class E2024D09Test {

    E2024D09 e2024D09 = new E2024D09();

    private static final String INPUT = """
            2333133121414131402""";

    @ParameterizedTest
    @MethodSource("testPart1Data")
    void testPart1(String input, String expected) {
        assertEquals(expected, e2024D09.part1(new PuzzleInput(input)));
    }

    private static Stream<Arguments> testPart1Data() {
        return Stream.of(
                Arguments.of(INPUT, "1928")
        );
    }

    @ParameterizedTest
    @MethodSource("testPart2Data")
    void testPart2(String input, String expected) {
        assertEquals(expected, e2024D09.part2(new PuzzleInput(input)));
    }

    private static Stream<Arguments> testPart2Data() {
        return Stream.of(
                Arguments.of(INPUT, "-1")
        );
    }
}
