package com.kengiroux.aoc.puzzles.event2024;

import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;

public class E2024D01Test {

    E2024D01 e2024D01 = new E2024D01();

    @ParameterizedTest
    @CsvSource({"1,-1"})
    void testPart1(String input, String expected) {
        assertEquals(expected, e2024D01.part1(List.of(input)));
    }

    @ParameterizedTest
    @CsvSource({"2,-1"})
    void testPart2(String input, String expected) {
        assertEquals(expected, e2024D01.part2(List.of(input)));
    }
}
