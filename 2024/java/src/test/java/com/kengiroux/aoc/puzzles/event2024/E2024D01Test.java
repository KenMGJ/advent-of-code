package com.kengiroux.aoc.puzzles.event2024;

import com.kengiroux.aoc.inputs.PuzzleInput;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.Arguments;
import org.junit.jupiter.params.provider.MethodSource;

import java.util.stream.Stream;

import static org.junit.jupiter.api.Assertions.assertEquals;

public class E2024D01Test {

    E2024D01 e2024D01 = new E2024D01();

    private static final String INPUT = """
            3   4
            4   3
            2   5
            1   3
            3   9
            3   3""";

    @ParameterizedTest
    @MethodSource("testPart1Data")
    void testPart1(String input, String expected) {
        assertEquals(expected, e2024D01.part1(new PuzzleInput(input)));
    }

    private static Stream<Arguments> testPart1Data() {
        return Stream.of(
                Arguments.of(INPUT, "11")
        );
    }

    @ParameterizedTest
    @MethodSource("testPart2Data")
    void testPart2(String input, String expected) {
        assertEquals(expected, e2024D01.part2(new PuzzleInput(input)));
    }

    private static Stream<Arguments> testPart2Data() {
        return Stream.of(
                Arguments.of(INPUT, "31")
        );
    }
}
