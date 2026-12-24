package com.kengiroux.aoc.puzzles.event2024;

import com.kengiroux.aoc.inputs.PuzzleInput;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.Arguments;
import org.junit.jupiter.params.provider.MethodSource;

import java.util.stream.Stream;

import static org.junit.jupiter.api.Assertions.assertEquals;

public class E2024D05Test {

    E2024D05 e2024D05 = new E2024D05();

    private static final String INPUT = """
            47|53
            97|13
            97|61
            97|47
            75|29
            61|13
            75|53
            29|13
            97|29
            53|29
            61|53
            97|53
            61|29
            47|13
            75|47
            97|75
            47|61
            75|61
            47|29
            75|13
            53|13
            
            75,47,61,53,29
            97,61,53,29,13
            75,29,13
            75,97,47,61,53
            61,13,29
            97,13,75,29,47""";

    @ParameterizedTest
    @MethodSource("testPart1Data")
    void testPart1(String input, String expected) {
        assertEquals(expected, e2024D05.part1(new PuzzleInput(input)));
    }

    private static Stream<Arguments> testPart1Data() {
        return Stream.of(
                Arguments.of(INPUT, "143")
        );
    }

    @ParameterizedTest
    @MethodSource("testPart2Data")
    void testPart2(String input, String expected) {
        assertEquals(expected, e2024D05.part2(new PuzzleInput(input)));
    }

    private static Stream<Arguments> testPart2Data() {
        return Stream.of(
                Arguments.of(INPUT, "123")
        );
    }
}
