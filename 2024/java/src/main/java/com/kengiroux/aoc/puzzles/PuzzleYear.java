package com.kengiroux.aoc.puzzles;

public enum PuzzleYear {
    YEAR_2015(2015, "2015"),
    YEAR_2016(2016, "2016"),
    YEAR_2017(2017, "2017"),
    YEAR_2018(2018, "2018"),
    YEAR_2019(2019, "2019"),
    YEAR_2020(2020, "2020"),
    YEAR_2021(2021, "2021"),
    YEAR_2022(2022, "2022"),
    YEAR_2023(2023, "2023"),
    YEAR_2024(2024, "2024");

    private final int year;
    private final String yearString;

    PuzzleYear(final int year, final String yearString) {
        this.year = year;
        this.yearString = yearString;
    }

    public int getYear() {
        return year;
    }

    public String yearString() {
        return yearString;
    }

    public static PuzzleYear fromInt(final int year) {
        for (PuzzleYear puzzleYear : PuzzleYear.values()) {
            if (puzzleYear.getYear() == year) {
                return puzzleYear;
            }
        }

        return null;
    }
}
