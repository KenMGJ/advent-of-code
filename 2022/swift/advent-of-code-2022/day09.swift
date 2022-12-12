//
//  day09.swift
//  advent-of-code-2022
//
//  Created by Ken Giroux on 12/7/22.
//

import Foundation

class Day09: Challenge {
    
    func part1() {
        let lines = inputToStringArray(input_day09)
        
        var visits: Set<Point> = Set()
        
        var head = Point(x: 0, y: 0)
        var tail = Point(x: 0, y: 0)
        visits.insert(tail)
        
        for line in lines {
            
            let pattern = #"^(D|L|R|U) (\d+)$"#
            let parts = parseFromRegex(pattern: pattern, input: line, parts: 2)
                        
            let dir = parts[0]
            let count = Int(parts[1])!
            
            for _ in 1...count {
                switch dir {
                case "D":
                    head = head.down(1)
                case "L":
                    head = head.left(1)
                case "R":
                    head = head.right(1)
                case "U":
                    head = head.up(1)
                default:
                    break
                }
                
                tail = nextMove(head, tail)
                visits.insert(tail)
            }
        }
        
        print(visits.count)
    }
    
    func nextMove(_ head: Point, _ tail: Point) -> Point {
        
        let k0 = head
        var k1 = tail
        
        if k0.x == 0 && k0.y == 0 {
            return k1
        }
        
        if k0.x == k1.x && abs(k0.y - k1.y) == 2 {
            if k0.y > k1.y {
                k1 = k1.up(1)
            } else {
                k1 = k1.down(1)
            }
        } else if abs(k0.x - k1.x) == 2 && k0.y == k1.y {
            if k0.x > k1.x {
                k1 = k1.right(1)
            } else {
                k1 = k1.left(1)
            }
        } else if k0.x != k1.x && k0.y != k1.y && (abs(k0.x - k1.x) > 1 || abs(k0.y - k1.y) > 1) {
            if k0.x > k1.x {
                k1 = k1.right(1)
                if k0.y > k1.y {
                    k1 = k1.up(1)
                } else {
                    k1 = k1.down(1)
                }
            } else {
                k1 = k1.left(1)
                if k0.y > k1.y {
                    k1 = k1.up(1)
                } else {
                    k1 = k1.down(1)
                }
            }
        }
        
        return k1
    }
    
    
    func part2() {
        let lines = inputToStringArray(input_day09)
        
        var visits: Set<Point> = Set()
        
        var head = Point(x: 0, y: 0)
        visits.insert(head)
        
        var tails = [
            Point(x: 0, y: 0), Point(x: 0, y: 0), Point(x: 0, y: 0), Point(x: 0, y: 0), Point(x: 0, y: 0),
            Point(x: 0, y: 0), Point(x: 0, y: 0), Point(x: 0, y: 0), Point(x: 0, y: 0)
        ]
        
        for line in lines {
            
            let pattern = #"^(D|L|R|U) (\d+)$"#
            let parts = parseFromRegex(pattern: pattern, input: line, parts: 2)
            
            let dir = parts[0]
            let count = Int(parts[1])!
            
            for _ in 1...count {
                switch dir {
                case "D":
                    head = head.down(1)
                case "L":
                    head = head.left(1)
                case "R":
                    head = head.right(1)
                case "U":
                    head = head.up(1)
                default:
                    break
                }
                
                for i in 0..<tails.count {
                    var t0: Point
                    if i == 0 {
                        t0 = head
                    } else {
                        t0 = tails[i-1]
                    }

                    let t1 = tails[i]
                    tails[i] = nextMove(t0, t1)
                }
                visits.insert(tails[8])
            }
        }
        
        print(visits.count)
    }
    
}
