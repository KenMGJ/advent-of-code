//
//  Day17.swift
//  advent-of-code-2022
//
//  Created by Ken Giroux on 12/16/22.
//

import Foundation

class Day17: Challenge {

    let shapes = [
        [
            [ 1, 1, 1, 1 ]
        ],
        [
            [ 0, 1, 0 ],
            [ 1, 1, 1 ],
            [ 0, 1, 0 ]
        ],
        [
            [ 0, 0, 1 ],
            [ 0, 0, 1 ],
            [ 1, 1, 1 ]
        ],
        [
            [ 1 ],
            [ 1 ],
            [ 1 ],
            [ 1 ]
        ],
        [
            [ 1, 1 ],
            [ 1, 1 ]
        ]
    ]

    let width = 7

    func part1() {
        let lines = inputToCharArrayArray(input_day17)
        let line = lines[0]

        // let (h, _, _) = runSimulation(line, maxStops: 2022, debug: false)
        // print(h)
        print(line)
    }

    func part2() {
        let lines = inputToCharArrayArray(input_day17_0)
        let line = lines[0]

        let (_, state, height) = runSimulation(line, maxStops: 1000, debug: false)

        var visited: Dictionary<Day17Tuple, [Int]> = [:]
        for i in 0..<state.count {

            if visited[state[i]] == nil {
                visited[state[i]] = []
            }

            var set = visited[state[i]]!
            set.append(i)
            visited[state[i]] = set

            if set.count > 2 && state[i+1] == state[set[0]+1] {

                let start = set[0]
                let end = i

                let times = 1_000_000_000_000 / (end - start)
                let mod = 1_000_000_000_000 % (end - start)
                let hWithMod = times * ( height[end] - height[start] ) + mod + height[start - 1]
                let hNoMod = times * ( height[end] - height[start] ) + height[start - 1]

                print("\(i)")
                print("CYCLE DETECTED: \(hWithMod) \(hNoMod)")
                break
            }
         }

        // Too low: 1539481267983
        // Too low: 1539481267984
        // Too low: 1540143884155
        // Too low: 1540804596248
        // Too low: 1540804597428
        // ? 1540804596487
    }

    func runSimulation(_ line: [Character], maxStops: Int, debug: Bool) -> (Int, [Day17Tuple], [Int]) {

        var lineIdx = 0

        var stops = 0
        var currentShapeIdx = 0
        var shapeRow = 0

        var board: [[Int]] = []

        var state: [Day17Tuple] = []
        var heights: [Int] = []

        while stops < maxStops {

            let currentShape = shapes[currentShapeIdx]

            if shapeRow == 0 {

                let idx = Day17Tuple(values: board.last ?? [], winDex: lineIdx, shapeDex: currentShapeIdx)
                state.append(idx)
                heights.append(board.count)

                board.append(newRow(width))
                board.append(newRow(width))
                board.append(newRow(width))
            }

            if shapeRow < currentShape.count {
                board.append(newRowForShape(currentShape, shapeRow, width))
                shapeRow += 1
            } else {

                let height = currentShape.count

                // Sideways move if possible
                let dir = line[lineIdx]
                lineIdx += 1
                if lineIdx == line.count {
                    lineIdx = 0
                }

                if dir == "<" {
                    if canMoveLeft(board) {
                        moveLeft(&board)
                    }
                } else if dir == ">" {
                    if canMoveRight(board) {
                        moveRight(&board)
                    }
                }

                // Down if possible
                if canMoveDown(board, height) {
                    moveDown(&board)
                } else {
                    setInStone(&board)
                    shapeRow = 0
                    stops += 1

                    currentShapeIdx += 1
                    if currentShapeIdx == shapes.count {
                        currentShapeIdx = 0
                    }

                    if stops % 100 == 0 {
                        print(". \(stops)")
                    }
                }
            }
        }

        if debug {
            printBoard(board)
        }
        return (board.count, state, heights)

    }

    func printBoard(_ board: [[Int]]) {
        for i in (0..<board.count).reversed() {
            let row = board[i]
            print("|", terminator: "")
            for r in row {
                if r == 0 {
                    print(".", terminator: "")
                } else if r == -1 {
                    print("#", terminator: "")
                } else {
                    print("@", terminator: "")
                }
            }
            print("|")
        }
    }

    func canMoveDown(_ board: [[Int]], _ height: Int) -> Bool {
        var sawOne = false

        // let upper = board.count - 1
        // let lower = upper - height

        for i in 1..<board.count {
            for j in 0..<board[i].count {
                if board[i][j] == 1 {
                    sawOne = true
                    if board[i-1][j] == -1 {
                        return false
                    }
                }
            }
        }

        return sawOne
    }

    func moveDown(_ board: inout [[Int]]) {
        for i in 1..<board.count {
            for j in 0..<board[i].count {
                if board[i][j] == 1 {
                    board[i-1][j] = 1
                    board[i][j] = 0
                }
            }
        }
        if board.last?.reduce(0, { x, y in x + y}) == 0 {
            board.removeLast()
        }
    }

    func canMoveLeft(_ board: [[Int]]) -> Bool {
        for i in 0..<board.count {
            for j in 0..<board[i].count {
                if board[i][j] == 1 {
                    if j == 0 {
                        return false
                    } else if board[i][j-1] == -1 {
                        return false
                    }
                }
            }
        }
        return true
    }

    func moveLeft(_ board: inout [[Int]]) {
        for i in 0..<board.count {
            for j in 0..<board[i].count {
                if board[i][j] == 1 {
                    board[i][j-1] = 1
                    board[i][j] = 0
                }
            }
        }
    }

    func canMoveRight(_ board: [[Int]]) -> Bool {
        for i in 1..<board.count {
            for j in 0..<board[i].count {
                if board[i][j] == 1 {
                    if j == board[i].count-1 {
                        return false
                    } else if board[i][j+1] == -1 {
                        return false
                    }
                }
            }
        }
        return true
    }

    func moveRight(_ board: inout [[Int]]) {
        for i in 1..<board.count {
            for j in (0..<board[i].count).reversed() {
                if board[i][j] == 1 {
                    board[i][j+1] = 1
                    board[i][j] = 0
                }
            }
        }
    }

    func setInStone(_ board: inout [[Int]]) {
        for i in 0..<board.count {
            for j in 0..<board[i].count {
                if board[i][j] == 1 {
                    board[i][j] = -1
                }
            }
        }
    }

    func removeTopRows(_ board: inout [[Int]]) {
        for i in (0..<board.count).reversed() {
            if board[i].reduce(0, { x, y in x + y}) == 0 {
                board.removeLast()
            } else {
                return
            }
        }
    }

    func newRowForShape(_ shape: [[Int]], _ row: Int, _ width: Int) -> [Int] {
        let rowOfShape = shape[shape.count - 1 - row]
        var row = [ 0, 0 ]
        for i in rowOfShape {
            row.append(i)
        }
        for _ in row.count..<width {
            row.append(0)
        }
        // if row.count > 7 {
        //     print("ROW > 7 \(row)")
        // }
        return row
    }

    func newRow(_ width: Int) -> [Int] {
        var row: [Int] = []
        for _ in 1...width {
            row.append(0)
        }
        return row
    }

}

class Day17Tuple {
    let value: String
    let winDex: Int
    let shapeDex: Int

    init(values: [Int], winDex: Int, shapeDex: Int) {

        var val = ""
        for v in values {
            var v0 = v
            if v0 != 0 {
                v0 = 1
            }
            val += String(v0)
        }

        self.value = val
        self.winDex = winDex
        self.shapeDex = shapeDex
    }

}

extension Day17Tuple: CustomStringConvertible {
    var description: String {
        return "value:\(value) winDex:\(winDex) shapeDex:\(shapeDex)"
    }
}

extension Day17Tuple: Hashable {
    static func == (lhs: Day17Tuple, rhs: Day17Tuple) -> Bool {
        return lhs.value == rhs.value && lhs.winDex == rhs.winDex && lhs.shapeDex == rhs.shapeDex
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(value)
        hasher.combine(winDex)
        hasher.combine(shapeDex)
    }
}
