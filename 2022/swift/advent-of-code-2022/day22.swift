//
//  day22.swift
//  advent-of-code-2022
//
//  Created by Ken Giroux on 12/21/22.
//

import Foundation

class Day22: Challenge {

    enum Direction {
        case right
        case down
        case left
        case up
    }

    enum State {
        case open
        case blocked
    }

    enum Turn {
        case left
        case right
        case stay
    }

    struct Step {
        let count: Int
        let turn: Turn
    }

    var maxX = 0
    var maxY = 0

    func part1() {
        let (board, path, start, maxX, maxY) = parseInput(input_day22)

        self.maxX = maxX
        self.maxY = maxY

        var current = start
        var dir: Direction = .right

        for p in path {
            for _ in 1...p.count {

                let next = next(board, current, dir: dir)

                if let bNext = board[next] {
                    if bNext == .open {
                        current = next
                    } else {
                        continue
                    }
                }
            }

            if p.turn == .left {
                switch dir {
                case .right:
                    dir = .up
                case .down:
                    dir = .right
                case .left:
                    dir = .down
                case .up:
                    dir = .left
                }
            } else if p.turn == .right {
                switch dir {
                case .right:
                    dir = .down
                case .down:
                    dir = .left
                case .left:
                    dir = .up
                case .up:
                    dir = .right
                }
            }
        }

        let facing: Int
        switch dir {
        case .right:
            facing = 0
        case .down:
            facing = 1
        case .left:
            facing = 2
        case .up:
            facing = 3
        }

        print((1000 * (current.y + 1)) + (4 * (current.x + 1)) + facing)
    }

    func next(_ board: Dictionary<Point, State>, _ point: Point, dir: Direction) -> Point {

        let next: Point

        switch dir {
        case .right:
            next = Point(x: point.x+1, y: point.y)
        case .down:
            next = Point(x: point.x, y: point.y+1)
        case .left:
            next = Point(x: point.x-1, y: point.y)
        case .up:
            next = Point(x: point.x, y: point.y-1)
        }

        if board[next] != nil {
            return next
        }

        switch dir {
        case .right:
            for i in 0...maxX {
                let p = Point(x: i, y: point.y)
                if board[p] != nil {
                    return p
                }
            }
        case .down:
            for i in 0...maxY {
                let p = Point(x: point.x, y: i)
                if board[p] != nil {
                    return p
                }
            }
        case .left:
            for i in (0...maxX).reversed() {
                let p = Point(x: i, y: point.y)
                if board[p] != nil {
                    return p
                }
            }
        case .up:
            for i in (0...maxY).reversed() {
                let p = Point(x: point.x, y: i)
                if board[p] != nil {
                    return p
                }
            }
        }

        return next
    }

    func parseInput(_ input: String) -> (Dictionary<Point, State>, [Step], Point, Int, Int) {
        let lines = inputToCharArrayArray(input)

        var start: Point?
        var board: Dictionary<Point, State> = [:]
        var maxX = 0
        var maxY = 0
        var path: [Character] = []

        var part1 = true

        var i = 0
        for line in lines {

            if part1 {
                if line.count > 0 {
                    for j in 0..<line.count {
                        if j > maxX {
                            maxX = j
                        }
                        let v = line[j]
                        if v != " " {
                            let p = Point(x: j, y: i)
                            if start == nil {
                                start = p
                            }
                            if v == "." {
                                board[p] = .open
                            } else {
                                board[p] =  .blocked
                            }
                        }
                    }
                    if i > maxY {
                        maxY = i
                    }
                    i += 1
                } else {
                    part1 = false
                }
            } else {
                path = line
            }
        }

        var pathSteps: [Step] = []

        var steps = ""
        for p in path {
            if p == "L" {
                pathSteps.append(Step(count: Int(steps)!, turn: .left))
                steps = ""
            } else if p == "R" {
                pathSteps.append(Step(count: Int(steps)!, turn: .right))
                steps = ""
            } else {
                steps += String(p)
            }
        }
        if steps != "" {
            pathSteps.append(Step(count: Int(steps)!, turn: .stay))
        }

        return (board, pathSteps, start!, maxX, maxY)
    }

    func part2() {
        let (board, path, start, maxX, maxY) = parseInput(input_day22_0)

        self.maxX = maxX
        self.maxY = maxY

        print(maxX)
        print(maxY)
    }

    func nextPart2(_ board: Dictionary<Point, State>, _ point: Point, dir: Direction) {

        // region 1:  51 <= x < 100,   0 <= y <  50
        // region 2: 101 <= x < 150,   0 <= y <  50
        // region 3:  51 <= x < 100,  51 <= y < 100
        // region 4:   0 <= x <  50, 101 <= y < 150
        // region 5:  51 <= x < 100, 101 <= y < 150
        // region 6:   0 <= x <  50, 151 <= y < 200

        

    }

}
