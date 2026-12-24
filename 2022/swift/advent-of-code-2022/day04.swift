//
//  day04.swift
//  advent-of-code-2022
//
//  Created by Ken Giroux on 12/3/22.
//

import Foundation

class Day04: Challenge {

    func part1() {

        let lines = inputToStringArray(input_day04)

        var count = 0

        for line in lines {
            let pattern = #"^(\d+)-(\d+),(\d+)-(\d+)$"#
            let parts = parseFromRegex(pattern: pattern, input: line, parts: 4)

            let a = Int(parts[0])!
            let b = Int(parts[1])!
            let c = Int(parts[2])!
            let d = Int(parts[3])!

            if doesOverlap(a: a, b: b, c: c, d: d) {
                count += 1
            }
        }

        print(count)
    }

    func doesOverlap(a: Int, b: Int, c: Int, d: Int) -> Bool {
        return ( a <= c && b >= d ) || ( c <= a && d >= b )
    }

    func doesPartialOverlap(a: Int, b: Int, c: Int, d: Int) -> Bool {
        for i in a ... b {
            for j in c ... d {
                if i == j {
                    return true
                }
            }
        }
        return false
    }

    func part2() {

        let lines = inputToStringArray(input_day04)

        var count = 0

        for line in lines {
            let pattern = #"^(\d+)-(\d+),(\d+)-(\d+)$"#
            let parts = parseFromRegex(pattern: pattern, input: line, parts: 4)

            let a = Int(parts[0])!
            let b = Int(parts[1])!
            let c = Int(parts[2])!
            let d = Int(parts[3])!

            if doesPartialOverlap(a: a, b: b, c: c, d: d) {
                count += 1
            }
        }

        print(count)

    }

}
