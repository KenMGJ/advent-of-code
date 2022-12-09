//
//  collections.swift
//  advent-of-code-2022
//
//  Created by Ken Giroux on 12/7/22.
//

import Foundation

protocol Stack {
    associatedtype T

    var count: Int { get }
    var peek: T? { get }

    mutating func pop() -> T
    mutating func push(_ item: T)
    mutating func reverse()
}

protocol Queue {
    associatedtype T

    var count: Int { get }
    var head: T? { get }
    var tail: T? { get }

    mutating func dequeue() -> T
    mutating func enqueue(_ item: T)
    mutating func reverse()
}

struct Dequeue<T>: Stack, Queue {

    var items: [T] = []

    var count: Int {
        return items.count
    }

    var head: T? {
        return items.first
    }

    var peek: T? {
        return items.last
    }

    var tail: T? {
        return items.last
    }

    mutating func dequeue() -> T {
        items.removeFirst()
    }

    mutating func enqueue(_ item: T) {
        items.append(item)
    }

    mutating func pop() -> T {
        items.removeLast()
    }

    mutating func push(_ item: T) {
        items.append(item)
    }

    mutating func reverse() {
        items.reverse()
    }
}

struct Point {
    var x: Int
    var y: Int

    mutating func down(_ units: Int) {
        y -= units
    }
    
    mutating func left(_ units: Int) {
        x -= units
    }
    
    mutating func right(_ units: Int) {
        x += units
    }
    
    mutating func up(_ units: Int) {
        y += units
    }
    
    func distance(_ other: Point) -> Double {
        return sqrt(pow(Double(other.x - x), 2) + pow(Double(other.y - y), 2))
    }

    func manhattanDistance(_ other: Point) -> Int {
        return abs(other.x - x) + abs(other.y - y)
    }
}

extension Point: Hashable {
    static func == (lhs: Point, rhs: Point) -> Bool {
        return lhs.x == rhs.x && lhs.y == rhs.y
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(x)
        hasher.combine(y)
    }
}

struct Point3D {
    var x: Int
    var y: Int
    var z: Int

    mutating func down(_ units: Int) {
        y -= units
    }
    
    mutating func back(_ units: Int) {
        z -= units
    }
    
    mutating func left(_ units: Int) {
        x -= units
    }
    
    mutating func out(_ units: Int) {
        z += units
    }
    
    mutating func right(_ units: Int) {
        x += units
    }
    
    mutating func up(_ units: Int) {
        y += units
    }
    
    func distance(_ other: Point3D) -> Double {
        return sqrt(pow(Double(other.x - x), 2) + pow(Double(other.y - y), 2) + pow(Double(other.z - z), 2))
    }

    func manhattanDistance(_ other: Point3D) -> Int {
        return abs(other.x - x) + abs(other.y - y) + abs(other.z - z)
    }
}

extension Point3D: Hashable {
    static func == (lhs: Point3D, rhs: Point3D) -> Bool {
        return lhs.x == rhs.x && lhs.y == rhs.y && lhs.z == rhs.z
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(x)
        hasher.combine(y)
        hasher.combine(z)
    }
}
