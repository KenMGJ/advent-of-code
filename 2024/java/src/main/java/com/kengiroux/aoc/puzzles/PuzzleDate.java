package com.kengiroux.aoc.puzzles;

public record PuzzleDate(PuzzleYear year, PuzzleDay day) {

    public static PuzzleDate of(int year, int day) {
        return new PuzzleDate(
                PuzzleYear.fromInt(year),
                PuzzleDay.fromInt(day)
        );
    }

    public String fileName() {
        return String.format("%s/%s.txt", year.yearString(), day.dayString());
    }
}
