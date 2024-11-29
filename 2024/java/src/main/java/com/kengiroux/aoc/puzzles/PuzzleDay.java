package com.kengiroux.aoc.puzzles;

public enum PuzzleDay {
    DAY_01("01"),
    DAY_02("02"),
    DAY_03("03"),
    DAY_04("04"),
    DAY_05("05"),
    DAY_06("06"),
    DAY_07("07"),
    DAY_08("08"),
    DAY_09("09"),
    DAY_10("10"),
    DAY_11("11"),
    DAY_12("12"),
    DAY_13("13"),
    DAY_14("14"),
    DAY_15("15"),
    DAY_16("16"),
    DAY_17("17"),
    DAY_18("18"),
    DAY_19("19"),
    DAY_20("20"),
    DAY_21("21"),
    DAY_22("22"),
    DAY_23("23"),
    DAY_24("24"),
    DAY_25("25");

    private final String day;

    PuzzleDay(String day) {
        this.day = day;
    }

    public String day() {
        return day;
    }
}
