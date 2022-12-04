//
//  day02.swift
//  advent-of-code-2022
//
//  Created by Ken Giroux on 12/1/22.
//

import Foundation

class Day02: Challenge {

    let points = [
        "A": 1,
        "B": 2,
        "C": 3,
        "X": 1,
        "Y": 2,
        "Z": 3,
    ]

    let winPoints = [
        "X": [
            "A": 3,
            "B": 0,
            "C": 6,
        ],
        "Y": [
            "A": 6,
            "B": 3,
            "C": 0,
        ],
        "Z": [
            "A": 0,
            "B": 6,
            "C": 3,
        ],
    ]

    let outcome = [
        "X": [
            "A": [3, 0],
            "B": [1, 0],
            "C": [2, 0],
        ],
        "Y": [
            "A": [1, 3],
            "B": [2, 3],
            "C": [3, 3],
        ],
        "Z": [
            "A": [2, 6],
            "B": [3, 6],
            "C": [1, 6],
        ],
    ]

    func part1() {

        var total = 0

        for line in inputToStringArray(input_day02) {

            let pattern = #"^(.) (.)$"#
            let parts = parseFromRegex(pattern: pattern, input: line, parts: 2)

            total += points[parts[1]]! + winPoints[parts[1]]![parts[0]]!
        }

        print(total)
    }

    func part2() {

        var total = 0

        for line in inputToStringArray(input_day02) {

            let pattern = #"^(.) (.)$"#
            let parts = parseFromRegex(pattern: pattern, input: line, parts: 2)

            let pick = outcome[parts[1]]![parts[0]]!
            total += pick[0] + pick[1]
        }

        print(total)

    }
}
