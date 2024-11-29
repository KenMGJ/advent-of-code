package com.kengiroux.aoc.puzzles;

public record PuzzleDate(PuzzleYear year, PuzzleDay day) {

    public String fileName() {
        return String.format("%s/%s.txt", year.year(), day.day());
    }
}
