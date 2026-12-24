//
//  day05.swift
//  advent-of-code-2022
//
//  Created by Ken Giroux on 12/4/22.
//

import Foundation

class Day05: Challenge {

    func part1() {
        let lines = inputToStringArray(input_day05)

        var (stacks, moves) = parseInput(lines)

        for m in moves {
            for _ in 0 ..< m.count {
                let val = stacks[m.from]?.removeLast()
                stacks[m.to]?.append(val!)
            }
        }

        var top: String = ""
        for i in 1...stacks.count {
            let last = stacks[i]?.last!
            top += last!
        }

        print(top)
    }

    struct Move {
        let count: Int
        let from: Int
        let to: Int
    }

    func parseMove(_ line: String) -> Move {

        let pattern = #"^move (\d+) from (\d) to (\d)$"#
        let parts = parseFromRegex(pattern: pattern, input: line, parts: 3)

        let count = Int(parts[0])!
        let from = Int(parts[1])!
        let to = Int(parts[2])!

        return Move(count: count, from: from, to: to)
    }

    func parseInput(_ lines: [String]) -> (Dictionary<Int, [String]>, [Move]) {

        var emptyFound = false
        var moves: [Move] = []

        var stacks: Dictionary<Int, [String]> = [:]

        for line in lines {

            if line == "" {
                emptyFound = true
            } else if emptyFound {
                moves.append(parseMove(line))
            } else {

                if line.contains("[") {

                    for i in stride(from: 1, to: line.count, by: 4) {
                        let stack = (i / 4) + 1
                        let char = line[line.index(line.startIndex, offsetBy: i)]

                        let container = String(char)
                        if container != " " {
                            if stacks[stack] == nil {
                                stacks[stack] = []
                            }

                            stacks[stack]?.insert(container, at: 0)
                        }
                    }
                }

            }
        }

        return (stacks, moves)
    }

    func part2() {
        let lines = inputToStringArray(input_day05)

        var (stacks, moves) = parseInput(lines)

        for m in moves {
            var tempStack: [String] = []
            for _ in 0 ..< m.count {
                let val = stacks[m.from]?.removeLast()
                tempStack.insert(val!, at: 0)
            }
            for t in tempStack {
                stacks[m.to]?.append(t)
            }
        }

        var top: String = ""
        for i in 1...stacks.count {
            let last = stacks[i]?.last!
            top += last!
        }

        print(top)
    }

}
