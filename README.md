# Advent of Code

My solutions to [Advent of Code](https://adventofcode.com), from 2015 on, gathered from nine separate repositories and a few projects that only ever lived on my Mac. Each repository's history was kept when it was merged in.

## What's here

| Year | Language | Days | Folder |
|---|---|---|---|
| 2015 | Perl | 1 to 25 | `2015/perl` |
| 2015 | Java | 1 to 19 | `2015/java` |
| 2016 | Perl | 1 to 10, 12, 15 (part 1) | `2016/perl` |
| 2016 | Swift | 11, 13 to 16 | `2016/swift` |
| 2016 | Go | 14 | `2016/go` |
| 2017 | Perl | 1 to 20, 22 to 25 | `2017/perl` |
| 2018 | Perl | 1 to 22 | `2018/perl` |
| 2018 | Go | 16, 19, 21 | `2018/go` |
| 2018 | Swift | 16, 19, 21 (the device puzzles) | `2018/swift` |
| 2018 | Commodore 64 BASIC | 1, 3 (input parser only) | `2018/c64-basic` |
| 2019 | Swift | 2 to 15, 25, with the Intcode computer | `2019/swift` |
| 2020 | Swift | 1 to 25 | `2020/swift` |
| 2021 | Go | 1 to 25 | `2021/go` |
| 2022 | Swift | 1 to 18, 21, 22, 25 (19, 20, and 23 started) | `2022/swift` |
| 2023 | Dart | 1 to 17, 18 (started) | `2023/dart` |
| 2024 | Java | 1 to 9 (and 2015 days 1 and 2) | `2024/java` |

Shared Perl files (the day template, README, and license from the original Perl repository) are in `perl/`.

The 2019 Swift project was called "hello" on my Mac and was never pushed. It also has 2018 days 21, 23, and 25, which reuse its virtual machine code.

## Puzzle inputs are not included

Advent of Code's creator asks that puzzle inputs not be shared, so none are committed, and they were removed from the history of every repository merged in here. Each solution reads its input from a local file that git ignores:

| Language | Input location |
|---|---|
| Swift | `input/dayNN.txt` beside the Xcode project, read by `readInput("dayNN")` |
| Go | `input/live/NN.txt` (the small examples in `input/test/` are committed) |
| Perl | the `.txt` file beside each day's script (example and test files are committed) |
| Java 2015 | `resources/dayNN.txt` |
| Dart 2023 | `input/2023-NN.txt` |
| Java 2024 | `input/` |

The examples from the puzzle descriptions stay in the code and tests.

## Building

- **Swift:** open the `.xcodeproj` in Xcode, choose the day in `main.swift`, and run. The projects target macOS 12 or later.
- **Go:** `go run ./cmd/advent-of-code` in the year's folder.
- **Perl:** `perl dayNN.pl` in the day's folder.
- **Java 2015:** `mvn package` (Maven); **Java 2024:** `./gradlew build`.
- **Dart 2023:** `dart run bin/aoc.dart -y 2023 -d N`.
- **Commodore 64 BASIC:** type or load a listing on a C64 (or in VICE) with the input on disk as a sequential file. Day 3 has three steps of its input parser, written December 3 to 5, 2018, from a disk image kept locally because it holds the input.
