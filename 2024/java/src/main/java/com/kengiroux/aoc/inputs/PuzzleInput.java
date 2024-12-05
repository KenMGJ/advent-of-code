package com.kengiroux.aoc.inputs;

import org.apache.commons.io.FileUtils;

import java.io.File;
import java.io.IOException;
import java.nio.charset.Charset;
import java.util.*;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Collectors;

public class PuzzleInput {

    private final List<String> lines;

    public PuzzleInput(final File file) {
        try {
            lines = FileUtils.readLines(file, Charset.defaultCharset());
        } catch (IOException ex) {
            throw new RuntimeException(ex);
        }
    }

    public PuzzleInput(final String contents) {
        lines = contents.lines().collect(Collectors.toList());
    }

    public List<String> lines() {
        return Collections.unmodifiableList(lines);
    }

    public List<List<String>> linesWithParts() {
        final List<List<String>> parts = new ArrayList<>();

        List<String> part = new ArrayList<>();
        for (var line : lines) {
            if ("".equals(line)) {
                parts.add(Collections.unmodifiableList(part));
                part = new ArrayList<>();
            } else {
                part.add(line);
            }
        }
        parts.add(Collections.unmodifiableList(part));

        return parts;
    }

    public List<String[]> lines(final Pattern pattern, final int groups) {

        final List<String[]> parsedLines = new ArrayList<>(lines.size());

        for (String line : lines) {
            final Matcher matcher = pattern.matcher(line);
            if (matcher.find()) {
                final String[] parsedLine = new String[groups];
                for (int i = 1; i <= groups; i++) {
                    parsedLine[i - 1] = matcher.group(i);
                }
                parsedLines.add(parsedLine);
            }
        }

        return Collections.unmodifiableList(parsedLines);
    }

    public List<int[]> linesOfInt() {

        final List<int[]> parsedLines = new ArrayList<>(lines.size());

        for (String line : lines) {
            final String[] parsedLine = line.split(" ");
            int[] parsedLineInt = new int[parsedLine.length];
            for (int i = 0; i < parsedLine.length; i++) {
                parsedLineInt[i] = Integer.parseInt(parsedLine[i]);
            }
            parsedLines.add(parsedLineInt);
        }

        return Collections.unmodifiableList(parsedLines);
    }

    public List<int[]> linesOfInt(final Pattern pattern, final int groups) {

        final List<int[]> parsedLines = new ArrayList<>(lines.size());

        for (String line : lines) {
            final Matcher matcher = pattern.matcher(line);
            if (matcher.find()) {
                final int[] parsedLine = new int[groups];
                for (int i = 1; i <= groups; i++) {
                    parsedLine[i - 1] = Integer.parseInt(matcher.group(i));
                }
                parsedLines.add(parsedLine);
            }
        }

        return Collections.unmodifiableList(parsedLines);
    }

    public char[][] toCharArrayArray() {

        char[][] chars = new char[lines.size()][lines.get(0).length()];

        int i = 0;
        for (String line : lines) {
            chars[i] = line.toCharArray();
            i++;
        }

        return chars;
    }

    public PositionMap toPositionMap() {
        return PositionMap.fromChars(toCharArrayArray());
    }
}
