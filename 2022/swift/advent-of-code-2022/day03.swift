//
//  day03.swift
//  advent-of-code-2022
//
//  Created by Ken Giroux on 12/3/22.
//

import Foundation

class Day03: Challenge {

    func part1() {

        let lines = inputToStringArray(input_day03)

        var priorities = 0

        for line in lines {
            let size = line.count / 2
            let c0 = line.prefix(size)
            let c1 = line.suffix(from: line.index(line.startIndex, offsetBy: size))

            let set0 = setOf(String(c0))
            let set1 = setOf(String(c1))
            let intersection = set0.intersection(set1)

            let priority = priority(intersection.first!)
            priorities += priority
        }

        print(priorities)
    }

    func setOf(_ chars: String) -> Set<Character> {
        var charSet: Set<Character> = Set()
        for c in chars {
            charSet.insert(c)
        }
        return charSet
    }

    func priority(_ char: Character) -> Int {
        let ascii = Int(char.asciiValue!)
        if ascii >= 97 {
            return ascii - 96
        }
        return ascii - 38
    }

    func part2() {

        let lines = inputToStringArray(input_day03)

        var priorities = 0

        for i in stride(from: 0, to: lines.count, by: 3) {
            let set0 = setOf(lines[i])
            let set1 = setOf(lines[i+1])
            let set2 = setOf(lines[i+2])
            let intersection = set0.intersection(set1).intersection(set2)

            let priority = priority(intersection.first!)
            priorities += priority
        }

        print(priorities)
    }
}
