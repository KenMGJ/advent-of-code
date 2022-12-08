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

    func distance(_ other: Point) -> Double {
        return sqrt(pow(Double(other.x - x), 2) + pow(Double(other.y - y), 2))
    }

    func manhattanDistance(_ other: Point) -> Int {
        return abs(other.x - x) + abs(other.y - y)
    }
}

struct Point3D {
    var x: Int
    var y: Int
    var z: Int

    func distance(_ other: Point3D) -> Double {
        return sqrt(pow(Double(other.x - x), 2) + pow(Double(other.y - y), 2) + pow(Double(other.z - z), 2))
    }

    func manhattanDistance(_ other: Point3D) -> Int {
        return abs(other.x - x) + abs(other.y - y) + abs(other.z - z)
    }
}
