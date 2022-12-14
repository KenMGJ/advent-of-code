//
//  day14.swift
//  advent-of-code-2022
//
//  Created by Ken Giroux on 12/13/22.
//

import Foundation

class Day14: Challenge {

    enum Day14Type {
        case rock
        case sand
    }

    var grid: Dictionary<Point, Day14Type> = [:]
    var leftLimit = Int.max
    var rightLimit = Int.min
    var upLimit = Int.min

    let origin = Point(x: 500, y: 0)

    func part1() {
        parseInput(input_day14)
        print(runSim(part2: false))
    }

    func part2() {
        parseInput(input_day14)
        upLimit += 2
        leftLimit = Int.min
        rightLimit = Int.max
        print(runSim(part2: true))
    }

    func runSim(part2: Bool) -> Int {
        var rested = 0

        while true {

            var pos = origin
            var abyss = false

            while true {

                if pos.y >= upLimit || pos.x <= leftLimit || pos.x >= rightLimit {
                    abyss = true
                    break
                }

                let up = pos.up(1)
                let upGrid = getGrid(up, part2: part2)
                let upLeft = up.left(1)
                let upLeftGrid = getGrid(upLeft, part2: part2)
                let upRight = up.right(1)
                let upRightGrid = getGrid(upRight, part2: part2)

                if pos == origin && upGrid != nil && upLeftGrid != nil && upRightGrid != nil {
                    return rested + 1
                }

                // check up
                if upGrid == nil {
                    pos = up
                    continue
                }

                // check up-left
                if upLeftGrid == nil {
                    pos = upLeft
                    continue
                }

                // check up-right
                if upRightGrid == nil {
                    pos = upRight
                    continue
                }

                grid[pos] = Day14Type.sand
                rested += 1
                pos = origin
            }

            if abyss == true {
                break
            }
        }

        return rested
    }

    func getGrid(_ point: Point, part2: Bool) -> Day14Type? {
        if part2 && point.y == upLimit {
            return Day14Type.rock
        }
        return grid[point]
    }

    func parseInput(_ input: String) {

        grid = [:]
        leftLimit = Int.max
        rightLimit = Int.min
        upLimit = Int.min

        for line in inputToStringArray(input) {
            let parts = line.components(separatedBy: " -> ")
            for i in 0..<parts.count-1 {
                let start = String(parts[i]).components(separatedBy: ",")
                let end = String(parts[i+1]).components(separatedBy: ",")

                var x0 = Int(start[0])!
                var y0 = Int(start[1])!
                var x1 = Int(end[0])!
                var y1 = Int(end[1])!

                if x0 > x1 {
                    let x2 = x0
                    x0 = x1
                    x1 = x2
                }

                if y0 > y1 {
                    let y2 = y0
                    y0 = y1
                    y1 = y2
                }

                if y0 > upLimit {
                    upLimit = y0
                }

                if y1 > upLimit {
                    upLimit = y1
                }

                if x0 < leftLimit {
                    leftLimit = x0
                }

                if x1 > rightLimit {
                    rightLimit = x1
                }

                if x0 == x1 {
                    for y in y0...y1 {
                        grid[Point(x: x0, y: y)] = Day14Type.rock
                    }
                } else {

                    for x in x0...x1 {
                        grid[Point(x: x, y: y0)] = Day14Type.rock
                    }
                }
            }
        }

    }

}
