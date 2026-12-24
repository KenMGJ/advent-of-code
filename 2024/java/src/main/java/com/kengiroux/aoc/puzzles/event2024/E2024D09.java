package com.kengiroux.aoc.puzzles.event2024;

import com.kengiroux.aoc.inputs.PuzzleInput;
import com.kengiroux.aoc.puzzles.Puzzle;
import com.kengiroux.aoc.puzzles.PuzzleDate;
import com.kengiroux.aoc.puzzles.PuzzleDay;
import com.kengiroux.aoc.puzzles.PuzzleYear;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.lang.invoke.MethodHandles;
import java.util.ArrayList;
import java.util.List;

public class E2024D09 extends Puzzle {

    private static final Logger LOGGER = LogManager.getLogger(MethodHandles.lookup().lookupClass());

    public static final PuzzleDate DATE = new PuzzleDate(PuzzleYear.YEAR_2024, PuzzleDay.DAY_09);

    public E2024D09() {
        super(DATE);
    }

    @Override
    public String part1(final PuzzleInput input) {

        final List<Integer> disk = getDiskPart1(input);

        int a = 0;
        int b = disk.size() - 1;

        while (a < b) {
            if (disk.get(a) != null) {
                a++;
                continue;
            }

            if (disk.get(b) == null) {
                disk.remove(b);
                b--;
                continue;
            }

            disk.set(a, disk.remove(b));
            a++;
            b--;
        }

        long sum = 0;
        for (int i = 0; i < disk.size(); i++) {
            final Integer val = disk.get(i);
            if (val != null) {
                sum += ((long)i * disk.get(i));
            }
        }

        return String.valueOf(sum);
    }

    private record MinMax(int a, int b) {

        int length() {
            return b - a + 1;
        }
    }

    @Override
    public String part2(final PuzzleInput input) {

        final Block[] disk = getDiskPart2(input);
        LOGGER.info("disk = {}", List.of(disk));

        final List<MinMax> frees = new ArrayList<>();
        final List<MinMax> files = new ArrayList<>();


        return NOT_IMPLEMENTED_ANSWER;
    }

    private List<Integer> getDiskPart1(final PuzzleInput input) {

        final char[] diskMap = input.lines().get(0).toCharArray();

        int id = 0;
        boolean file = true;
        final List<Integer> disk = new ArrayList<>();

        for (var d : diskMap) {
            final var blocks = Integer.parseInt(String.valueOf(d));
            for (int i = 0; i < blocks; i++) {
                disk.add(file ? id : null);
            }
            if (file) {
                id++;
            }
            file = !file;
        }

        return disk;
    }

    private enum BlockType { FILE, FREE }

    private record Block(BlockType type, int id) {

        static Block newBlock(int id) {
            return new Block(BlockType.FILE, id);
        }
    }

    private static final Block FREE_BLOCK = new Block(BlockType.FREE, -1);

    private Block[] getDiskPart2(final PuzzleInput input) {

        final char[] diskMap = input.lines().get(0).toCharArray();

        int id = -1;
        boolean file = false;
        final List<Block> disk = new ArrayList<>();

        for (var d : diskMap) {
            file = !file;
            if (file) {
                id++;
            }

            final var blocks = Integer.parseInt(String.valueOf(d));
            for (int i = 0; i < blocks; i++) {
                if (file) {
                    disk.add(Block.newBlock(id));
                } else {
                    disk.add(FREE_BLOCK);
                }
            }
        }

        return disk.toArray(new Block[0]);
    }
}
