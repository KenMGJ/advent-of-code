//
//  day13.swift
//  advent-of-code-2016
//
//  Created by Ken Giroux on 12/6/20.
//

import Foundation
import simd

enum Direction {
    case up
    case right
    case down
    case left
}

struct Point {
    let x: Int
    let y: Int
}

extension Point: Equatable, Hashable {
    static func == (lhs: Point, rhs: Point) -> Bool {
        return lhs.x == rhs.x && lhs.y == rhs.y
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(x)
        hasher.combine(y)
    }
}

class Day13: Challenge {
    
    let favorite = 10
    var isOpenCache = Dictionary<Point, Bool>()
    
    let goal = Point(x: 7, y: 4)
    
    func part1() {
/*
        var len = 0
        for y in 0...6 {
            for x in 0...9 {
                len = shortest(Point(x:x,y:y))
            }
        }
        
        print("\(len)")
 */
    }
    
    func shortest(_ point: Point, direction: Direction) -> Int {
        if point == goal {
            return 0
        }
        
        /*
        var short = 0
        if x > 0 && direction != .right {
            
        } else if x
 */
        return 0
    }
    
    func isOpen(_ space: Point) -> Bool {
        
        if let val = isOpenCache[space] {
            return val
        }
        
        let x = space.x
        let y = space.y
        var val = (x * x) + (3 * x) + (2 * x * y) + y + (y * y)
        val = val + 10
        
        let sVal = String(val, radix: 2)
        let count = Array(sVal).reduce(0, { a, b in a + (b == "1" ? 1 : 0)})
        
        return count % 2 == 0
    }
    
    func part2() {
    }
}
