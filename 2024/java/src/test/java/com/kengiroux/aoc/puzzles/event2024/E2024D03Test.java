package com.kengiroux.aoc.puzzles.event2024;

import com.kengiroux.aoc.inputs.PuzzleInput;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.Arguments;
import org.junit.jupiter.params.provider.MethodSource;

import java.util.stream.Stream;

import static org.junit.jupiter.api.Assertions.assertEquals;

public class E2024D03Test {

    E2024D03 e2024D03 = new E2024D03();

    private static final String INPUT = """
            xmul(2,4)%&mul[3,7]!@^do_not_mul(5,5)+mul(32,64]then(mul(11,8)mul(8,5))""";

    @ParameterizedTest
    @MethodSource("testPart1Data")
    void testPart1(String input, String expected) {
        assertEquals(expected, e2024D03.part1(new PuzzleInput(input)));
    }

    private static Stream<Arguments> testPart1Data() {
        return Stream.of(
                Arguments.of(INPUT, "161")
        );
    }
    private static final String INPUT_2 = """
        xmul(2,4)&mul[3,7]!^don't()_mul(5,5)+mul(32,64](mul(11,8)undo()?mul(8,5))""";

    @ParameterizedTest
    @MethodSource("testPart2Data")
    void testPart2(String input, String expected) {
        assertEquals(expected, e2024D03.part2(new PuzzleInput(input)));
    }

    private static Stream<Arguments> testPart2Data() {
        return Stream.of(
                Arguments.of(INPUT_2, "48")
        );
    }
}
