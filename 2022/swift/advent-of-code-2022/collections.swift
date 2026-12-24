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
    var isEmpty: Bool { get }
    var isNotEmpty: Bool { get }
    var peek: T? { get }

    func pop() -> T
    func push(_ item: T)
    func reverse()
}

protocol Queue {
    associatedtype T

    var count: Int { get }
    var head: T? { get }
    var isEmpty: Bool { get }
    var isNotEmpty: Bool { get }
    var tail: T? { get }

    func dequeue() -> T
    func enqueue(_ item: T)
    func reverse()
}

class Dequeue<T>: Stack, Queue {

    var items: [T] = []

    var count: Int {
        return items.count
    }

    var head: T? {
        return items.first
    }

    var isEmpty: Bool {
        return items.count == 0
    }

    var isNotEmpty: Bool {
        return items.count > 0
    }

    var peek: T? {
        return items.last
    }

    var tail: T? {
        return items.last
    }

    func dequeue() -> T {
        items.removeFirst()
    }

    func enqueue(_ item: T) {
        items.append(item)
    }

    func pop() -> T {
        items.removeLast()
    }

    func push(_ item: T) {
        items.append(item)
    }

    func reverse() {
        items.reverse()
    }
}

class Point {
    var x: Int
    var y: Int

    init(x: Int, y: Int) {
        self.x = x
        self.y = y
    }

    func down(_ units: Int) -> Point {
        return Point(x: x, y: y - units)
    }
    
    func left(_ units: Int) -> Point {
        return Point(x: x - units, y: y)
    }
    
    func right(_ units: Int) -> Point {
        return Point(x: x + units, y: y)
    }
    
    func up(_ units: Int) -> Point {
        return Point(x: x, y: y + units)
    }
    
    func distance(_ other: Point) -> Double {
        return sqrt(pow(Double(other.x - x), 2) + pow(Double(other.y - y), 2))
    }

    func manhattanDistance(_ other: Point) -> Int {
        return abs(other.x - x) + abs(other.y - y)
    }
}

extension Point: CustomStringConvertible {
    public var description: String {
        return "(\(x),\(y))"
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

class Point3D {
    var x: Int
    var y: Int
    var z: Int

    init(x: Int, y: Int, z: Int) {
        self.x = x
        self.y = y
        self.z = z
    }

    func down(_ units: Int) {
        y -= units
    }
    
    func back(_ units: Int) {
        z -= units
    }
    
    func left(_ units: Int) {
        x -= units
    }
    
    func out(_ units: Int) {
        z += units
    }
    
    func right(_ units: Int) {
        x += units
    }
    
    func up(_ units: Int) {
        y += units
    }
    
    func distance(_ other: Point3D) -> Double {
        return sqrt(pow(Double(other.x - x), 2) + pow(Double(other.y - y), 2) + pow(Double(other.z - z), 2))
    }

    func manhattanDistance(_ other: Point3D) -> Int {
        return abs(other.x - x) + abs(other.y - y) + abs(other.z - z)
    }
}

extension Point3D: CustomStringConvertible {
    public var description: String {
        return "(\(x),\(y),\(z))"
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

struct Pair<T> {
    var left: T
    var right: T
}
