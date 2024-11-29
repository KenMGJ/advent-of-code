package com.kengiroux.aoc;

import com.kengiroux.aoc.puzzles.Puzzle;
import com.kengiroux.aoc.puzzles.e2015.Day01;

public class Main {
    public static void main(String[] args) {
        final Puzzle puzzle = new Day01();
        System.out.println(puzzle.part1());
        System.out.println(puzzle.part2());
    }
}
