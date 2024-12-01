package com.kengiroux.aoc.puzzles;

public enum PuzzleDay {
    DAY_01(1, "01"),
    DAY_02(2, "02"),
    DAY_03(3, "03"),
    DAY_04(4, "04"),
    DAY_05(5, "05"),
    DAY_06(6, "06"),
    DAY_07(7, "07"),
    DAY_08(8, "08"),
    DAY_09(9, "09"),
    DAY_10(10, "10"),
    DAY_11(11, "11"),
    DAY_12(12, "12"),
    DAY_13(13, "13"),
    DAY_14(14, "14"),
    DAY_15(15, "15"),
    DAY_16(16, "16"),
    DAY_17(17, "17"),
    DAY_18(18, "18"),
    DAY_19(19, "19"),
    DAY_20(20, "20"),
    DAY_21(21, "21"),
    DAY_22(22, "22"),
    DAY_23(23, "23"),
    DAY_24(24, "24"),
    DAY_25(25, "25");

    private final int day;
    private final String dayString;

    PuzzleDay(final int day, final String dayString) {
        this.day = day;
        this.dayString = dayString;
    }

    public int getDay() {
        return day;
    }

    public String dayString() {
        return dayString;
    }

    public static PuzzleDay fromInt(final int day) {
        for (PuzzleDay puzzleDay : PuzzleDay.values()) {
            if (puzzleDay.getDay() == day) {
                return puzzleDay;
            }
        }

        return null;
    }
}
