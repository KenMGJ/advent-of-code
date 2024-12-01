package com.kengiroux.aoc.puzzles.event2015;

import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;

public class E2015D01Test {

    E2015D01 e2015D01 = new E2015D01();

    @ParameterizedTest
    @CsvSource({"(()),0", "()(),0", "(((,3", "(()(()(,3", "))(((((,3", "()),-1", "))(,-1", "))),-3", ")())()),-3"})
    void testPart1(String input, String expected) {
        assertEquals(expected, e2015D01.part1(List.of(input)));
    }

    @ParameterizedTest
    @CsvSource({"),1", "()()),5"})
    void testPart2(String input, String expected) {
        assertEquals(expected, e2015D01.part2(List.of(input)));
    }
}
