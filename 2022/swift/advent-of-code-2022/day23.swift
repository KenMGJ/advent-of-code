//
//  day23.swift
//  advent-of-code-2022
//
//  Created by Ken Giroux on 12/23/22.
//

import Foundation

class Day23: Challenge {

    var minX = 0
    var maxX = 0
    var minY = 0
    var maxY = 0

    var crater: Dictionary<Point, Bool> = [:]

    func part1() {
        parseInput(input_day23_0)

        print("\(minX) \(maxX) \(minY) \(maxY)")
        print(crater)
    }

    func part2() {
    }

    func parseInput(_ input: String) {
        let lines = inputToCharArrayArray(input)

        minX = 0
        maxX = 0
        minY = 0
        maxY = 0

        crater = [:]

        for i in 0..<lines.count {
            let line = lines[i]

            minY = min(minY, i)
            maxY = max(maxY, i)

            for j in 0..<line.count {

                let c = line[j]

                minX = min(minX, i)
                maxX = max(maxX, i)

                let e: Bool
                if c == "#" {
                    e = true
                } else {
                    e = false
                }

                crater[Point(x: j, y: i)] = e
            }
        }
    }

}
