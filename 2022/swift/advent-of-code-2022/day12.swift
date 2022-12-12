//
//  day12.swift
//  advent-of-code-2022
//
//  Created by Ken Giroux on 12/10/22.
//

import Foundation

struct VertexDay12 {
    let point: Point
    let value: Int
}

extension VertexDay12: Hashable {
    static func == (lhs: VertexDay12, rhs: VertexDay12) -> Bool {
        return lhs.point == rhs.point && lhs.value == rhs.value
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(point)
        hasher.combine(value)
    }
}

class Day12: Challenge {

    var distPart1: Int?

    func part1() {
        let (graph, start, end) = parseInput(input_day12)
        distPart1 = distances(graph, start, end)
        print(distPart1!)
    }
    
    func part2() {

        let (graph, start, end) = parseInput(input_day12)
        var lows: Set<VertexDay12> = Set()
        lows.insert(start)

        for g in graph {
            if g.value == 1 {
                lows.insert(g)
            }
        }

        var min = Int.max
        var i = 1
        for l in lows {
            let distance = distances(graph, l, end)
            if distance < min {
                min = distance
            }
            i += 1
        }
        print(min)

    }

    func distances(_ graph: Set<VertexDay12>, _ start: VertexDay12, _ end: VertexDay12) -> Int {

        var dist: Dictionary<VertexDay12, Int> = [:]
        var queue: Set<VertexDay12> = Set()

        for p in graph {
            if p == start {
                dist[p] = 0
            } else {
                dist[p] = Int.max
            }
            queue.insert(p)
        }

        while queue.count > 0 {
            if let v = selectNext(dist, queue) {
                queue.remove(v)

                for n in getNeighbors(graph, v) {
                    let alt = dist[v]! + 1
                    if alt < dist[n]! {
                        dist[n] = alt
                        if n == end {
                            return alt
                        }
                    }
                }
            }

            var min = Int.max
            for q in queue {
                let new = dist[q]!
                if new < min {
                    min = new
                }
            }
            if min == Int.max {
                break
            }
        }

        return dist[end] ?? Int.max
    }

    func getNeighbors(_ graph: Set<VertexDay12>, _ v: VertexDay12) -> Set<VertexDay12> {

        let left = Point(x: v.point.x-1, y: v.point.y)
        let up = Point(x: v.point.x, y: v.point.y+1)
        let right = Point(x: v.point.x+1, y: v.point.y)
        let down = Point(x: v.point.x, y: v.point.y-1)

        var neighbors: Set<VertexDay12> = Set()

        for g in graph {
            if g.value - 1 <= v.value {
                switch g.point {
                case left, up, right, down:
                    neighbors.insert(g)
                default:
                    break
                }
            }
        }

        return neighbors
    }

    func selectNext(_ dist: Dictionary<VertexDay12, Int>, _ queue: Set<VertexDay12>) -> VertexDay12? {
        var found: VertexDay12?
        var min = Int.max

        for v in queue {
            let val = dist[v] ?? Int.max
            if val < min {
                found = v
                min = val
            }
        }

        return found
    }

    func parseInput(_ input: String) -> (Set<VertexDay12>, VertexDay12, VertexDay12) {
        let lines = inputToCharArrayArray(input)

        var graph: Set<VertexDay12> = Set()
        var start: VertexDay12? = nil
        var end: VertexDay12? = nil

        for i in 0..<lines.count {
            let line = lines[i]
            for j in 0..<line.count {
                let c = line[j]

                let point = Point(x: j, y: i)
                var value: Int

                if c == "S" {
                    value = 1
                } else if c == "E" {
                    value = 27
                } else {
                    value = Int(c.asciiValue! - 96)
                }

                let vertex = VertexDay12(point: point, value: value)
                if c == "S" {
                    start = vertex
                } else if c == "E" {
                    end = vertex
                }

                graph.insert(vertex)
            }

        }

        return (graph, start!, end!)
    }

}
