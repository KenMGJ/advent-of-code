//
//  day15.swift
//  advent-of-code-2022
//
//  Created by Ken Giroux on 12/14/22.
//

import Foundation

class Day15: Challenge {

    var closest: Dictionary<Point, Point> = [:]
    var detections: Dictionary<Point, Set<Point>> = [:]
    var sensors: Set<Point> = Set()
    var beacons: Set<Point> = Set()

    // let input = input_day15_0
    // let row = 10
    // let max = 20

    let input = input_day15
    let row = 2000000
    let max = 4000000

    func part1() {
        parseInput(input)

        var noBeacons: Set<Point> = Set()

        for (s, b) in closest {
            let d = s.manhattanDistance(b)

            let foot = getFootprint(s, distance: d, row: row)
            if let f = foot[row] {
                for s in f {
                    let p = Point(x: s, y: row)
                    if !beacons.contains(p) {
                        noBeacons.insert(p)
                    }
                }
            }
        }

        print(noBeacons.count)
    }

    func part2() {

        print("closest count: \(closest.count)")
        var i = 1
        for (s, b) in closest {
            getJustOutside(s, distance: s.manhattanDistance(b))
            i += 1
        }

        for o in outside {
            var found = false
            for (s, b) in closest {
                if inRange(o, sensor: s, beacon: b) {
                    found = true
                }
            }
            if !found {
                print((o.x * max) + o.y)
                break
            }
        }
    }

    func inRange(_ p: Point, sensor: Point, beacon: Point) -> Bool {
        let d = sensor.manhattanDistance(beacon)
        return sensor.manhattanDistance(p) <= d
    }

    var tempOutside: Dictionary<Point, Int> = [:]
    var outside: Set<Point> = []

    func getJustOutside(_ s: Point, distance: Int) {

        let x = s.x
        let y = s.y

        let minY = y - (distance + 1)
        let maxY = y + distance + 1

        insertIfInRange(Point(x: x, y: minY))

        var j = 1
        for i in minY+1..<y {
            insertIfInRange(Point(x: x-j, y: i))
            insertIfInRange(Point(x: x+j, y: i))
            j += 1
        }

        insertIfInRange(Point(x: x+j, y: y))
        insertIfInRange(Point(x: x-j, y: y))

        j = 1
        for i in y+1..<maxY {
            insertIfInRange(Point(x: x-j, y: i))
            insertIfInRange(Point(x: x+j, y: i))
            j += 1
        }

    }

    var maxClose = 0

    func insertIfInRange(_ p: Point) {
        if p.x >= 0 && p.x <= max && p.y >= 0 && p.y <= max {
            let inRange = (tempOutside[p] ?? 0) + 1
            if inRange > maxClose {
                maxClose = inRange
                print(maxClose)
            }
            tempOutside[p] = inRange
            if inRange > 1 {
                outside.insert(p)
            }
        }
    }

    func getFootprint(_ s: Point, distance: Int, row: Int) -> Dictionary<Int, Set<Int>> {
        var footprint: Dictionary<Int, Set<Int>> = [:]

        let x = s.x
        let y = s.y

        if y-distance <= row && row <= y+distance {
            for j in x-distance...x+distance {
                if s.manhattanDistance(Point(x: j, y: row)) <= distance {
                    if footprint[row] == nil {
                        footprint[row] = Set()
                    }
                    footprint[row]!.insert(j)
                }
            }
        }

        return footprint
    }

    func parseInput(_ input: String) {

        closest = [:]
        detections = [:]

        let lines = inputToStringArray(input)
        for line in lines {

            let pattern = #"^Sensor at x=(-?\d+), y=(-?\d+): closest beacon is at x=(-?\d+), y=(-?\d+)$"#
            let parts = parseFromRegex(pattern: pattern, input: line, parts: 4)

            let x0 = Int(parts[0])!
            let y0 = Int(parts[1])!

            let sensor = Point(x: x0, y: y0)
            sensors.insert(sensor)

            let x1 = Int(parts[2])!
            let y1 = Int(parts[3])!

            let beacon = Point(x: x1, y: y1)
            beacons.insert(beacon)

            closest[sensor] = beacon

            if detections[beacon] == nil {
                detections[beacon] = Set()
            }
            detections[beacon]!.insert(sensor)

        }
    }

}
