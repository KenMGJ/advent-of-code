package com.kengiroux.aoc.puzzles.event2024;

import com.kengiroux.aoc.inputs.PuzzleInput;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.Arguments;
import org.junit.jupiter.params.provider.MethodSource;

import java.util.stream.Stream;

import static org.junit.jupiter.api.Assertions.assertEquals;

public class E2024D08Test {

    E2024D08 e2024D08 = new E2024D08();

    private static final String INPUT = """
            ............
            ........0...
            .....0......
            .......0....
            ....0.......
            ......A.....
            ............
            ............
            ........A...
            .........A..
            ............
            ............""";

    @ParameterizedTest
    @MethodSource("testPart1Data")
    void testPart1(String input, String expected) {
        assertEquals(expected, e2024D08.part1(new PuzzleInput(input)));
    }

    private static Stream<Arguments> testPart1Data() {
        return Stream.of(
                Arguments.of(INPUT, "14")
        );
    }

    @ParameterizedTest
    @MethodSource("testPart2Data")
    void testPart2(String input, String expected) {
        assertEquals(expected, e2024D08.part2(new PuzzleInput(input)));
    }

    private static Stream<Arguments> testPart2Data() {
        return Stream.of(
                Arguments.of(INPUT, "34")
        );
    }
}
