//
//  day18.swift
//  advent-of-code-2022
//
//  Created by Ken Giroux on 12/17/22.
//

import Foundation

class Day18: Challenge {

    func part1() {
        let (grid, minX, maxX, minY, maxY, minZ, maxZ) = parseInput(input_day18_0)
        let area = calculateSurfaceArea(grid, minX: minX, maxX: maxX, minY: minY, maxY: maxY, minZ: minZ, maxZ: maxZ)
        print(area)
    }

    func calculateSurfaceArea(_ grid: Set<Point3D>, minX: Int, maxX: Int, minY: Int, maxY: Int, minZ: Int, maxZ: Int) -> Int {

        var area = 0

        for c in grid {
            var exposed = 6
            if minX <= c.x-1 {
                let p = Point3D(x: c.x-1, y: c.y, z: c.z)
                if grid.contains(p) {
                    exposed -= 1
                }
            }
            if c.x+1 <= maxX {
                let p = Point3D(x: c.x+1, y: c.y, z: c.z)
                if grid.contains(p) {
                    exposed -= 1
                }
            }
            if minY <= c.y-1 {
                let p = Point3D(x: c.x, y: c.y-1, z: c.z)
                if grid.contains(p) {
                    exposed -= 1
                }
            }
            if c.y+1 <= maxY {
                let p = Point3D(x: c.x, y: c.y+1, z: c.z)
                if grid.contains(p) {
                    exposed -= 1
                }
            }
            if minZ <= c.z-1 {
                let p = Point3D(x: c.x, y: c.y, z: c.z-1)
                if grid.contains(p) {
                    exposed -= 1
                }
            }
            if c.z+1 <= maxZ {
                let p = Point3D(x: c.x, y: c.y, z: c.z+1)
                if grid.contains(p) {
                    exposed -= 1
                }
            }

            area += exposed
        }

        return area
    }

    func part2() {

        var (grid, minX, maxX, minY, maxY, minZ, maxZ) = parseInput(input_day18)

        var trapped: Set<Point3D> = Set()

        for x in minX+1...maxX-1 {
            for y in minY+1...maxY-1 {
                for z in minZ+1...maxZ-1 {
                    let p = Point3D(x: x, y: y, z: z)
                    if !grid.contains(p) {
                        trapped.insert(p)
                    }
                }
            }
        }

        print(trapped)
    }

    func parseInput(_ input: String) -> (Set<Point3D>, Int, Int, Int, Int, Int, Int) {
        var grid: Set<Point3D> = Set()

        var minX = Int.max
        var maxX = Int.min
        var minY = Int.max
        var maxY = Int.min
        var minZ = Int.max
        var maxZ = Int.min

        for line in inputToStringArray(input) {

            let pattern = #"^(-?\d+),(-?\d+),(-?\d+)$"#
            let parts = parseFromRegex(pattern: pattern, input: line, parts: 3)

            let x = Int(parts[0])!
            minX = min(minX, x)
            maxX = max(maxX, x)

            let y = Int(parts[1])!
            minY = min(minY, y)
            maxY = max(maxY, y)

            let z = Int(parts[2])!
            minZ = min(minZ, z)
            maxZ = max(maxZ, z)

            grid.insert(Point3D(x: x, y: y, z: z))

        }

        return (grid, minX, maxX, minY, maxY, minZ, maxZ)
    }
}
