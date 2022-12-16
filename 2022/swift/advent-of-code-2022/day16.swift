//
//  day16.swift
//  advent-of-code-2022
//
//  Created by Ken Giroux on 12/15/22.
//

import Foundation

class Day16: Challenge {

    var valves: Dictionary<String, Day16Valve> = [:]
    var dist: Dictionary<Day16Valve, Dictionary<Day16Valve, Int>> = [:]
    var nonZero: Set<Day16Valve> = Set()

    func part1() {
        parseInput(input_day16)
        floydWarshall(valves)
        nonZero = Set(valves.filter({ _, v in v.rate > 0 }).map({ _, v in v }))

        var pressure = 0
        for m in possibleMoves(valves["AA"]!, [], 30) {
            pressure = max(pressure, calculatePressure(m, valves["AA"]!, 30))
        }
        print(pressure)
    }

    func part2() {

        let moves = possibleMoves(valves["AA"]!, [], 26)

        let aa = valves["AA"]!
        var maxScore: Dictionary<Set<Day16Valve>, Int> = [:]

        for m in moves {
            let setM = Set(m)
            maxScore[setM] = max(maxScore[setM] ?? 0, calculatePressure(m, aa, 26))
        }

        var maxPressure = 0
        for (k, v) in maxScore {
            for (k1, v1) in maxScore {
                if k.intersection(k1).isEmpty {
                    let total = v + v1
                    if total > maxPressure {
                        maxPressure = total
                    }
                }
            }
        }
        print(maxPressure)
    }

    func calculatePressure(_ moves: [Day16Valve], _ start: Day16Valve, _ time: Int) -> Int {
        var current = start
        var pressure = start.rate
        var timeRemaining = time

        for m in moves {
            timeRemaining -= dist[current]![m]! + 1
            pressure += m.rate * timeRemaining
            current = m
        }

        return pressure
    }

    func possibleMoves(_ current: Day16Valve, _ openValves: [Day16Valve], _ timeLeft: Int) -> [[Day16Valve]] {

        var moves: [[Day16Valve]] = []

        for n in nonZero {
            let t1 = dist[current]![n]!
            var ov = openValves
            if !openValves.contains(n) && t1 <= timeLeft {
                ov.append(n)

                for o in possibleMoves(n, ov, timeLeft - t1 - 1) {
                    moves.append(o)
                }

            } else {
                moves.append(ov)
            }

        }

        return moves
    }

    func floydWarshall(_ valves: Dictionary<String, Day16Valve>) {

        dist = [:]

        for (_, v0) in valves {
            for (name, v1) in valves {
                if dist[v0] == nil {
                    dist[v0] = [:]
                }
                if v0 == v1 {
                    dist[v0]![v1] = 0
                } else if v0.connections.contains(name) {
                    dist[v0]![v1] = 1
                } else {
                    dist[v0]![v1] = Int(Int8.max)
                }
            }
        }

        for (_, k) in valves {
            for (_, i) in valves {
                for (_, j) in valves {
                    dist[i]![j] = min(dist[i]![j]!, dist[i]![k]! + dist[k]![j]!)
                }
            }
        }
    }

    func parseInput(_ input: String) {

        valves = [:]

        let lines = inputToStringArray(input)
        for line in lines {

            let pattern = #"^Valve (.*) has flow rate=(\d+); tunnels? leads? to valves? (.*)$"#
            let parts = parseFromRegex(pattern: pattern, input: line, parts: 3)

            let name = String(parts[0])
            let rate = Int(parts[1])!
            let end = String(parts[2]).components(separatedBy: ", ").map({ String($0) })

            valves[name] = Day16Valve(name: name, rate: rate, connections: Set(end))
        }
    }

}

class Day16Valve: CustomStringConvertible {

    let name: String
    let rate: Int
    let connections: Set<String>

    init(name: String, rate: Int, connections: Set<String>) {
        self.name = name
        self.rate = rate
        self.connections = connections
    }

    var description: String {
        // return "\(name) rate:\(rate) open:\(open) connections:\(connections)"
        return name
    }
}

extension Day16Valve: Hashable {
    static func == (lhs: Day16Valve, rhs: Day16Valve) -> Bool {
        return lhs.name == rhs.name
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(name)
    }
}
