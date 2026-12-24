//
//  day20.swift
//  advent-of-code-2022
//
//  Created by Ken Giroux on 12/20/22.
//

import Foundation

class Day20Node {
    let value: Int
    weak var previous: Day20Node?
    var next: Day20Node?

    init(value: Int, previous: Day20Node? = nil, next: Day20Node? = nil) {
        self.value = value
        self.previous = previous
        self.next = next
    }
}

class Day20: Challenge {

    var node: Day20Node?
    var nodes: [Day20Node] = []

    func part1() {
        parseInput(input_day20_0)
        mix()
    }

    func part2() {
    }

    func mix() {
    }

    func parseInput(_ input: String) {

        nodes = []

        var first: Day20Node?
        var last: Day20Node?
        var previous: Day20Node?

        let lines = inputToIntArray(input)
        for line in lines {

            let new = Day20Node(value: line)

            if first == nil {
                first = new
            }

            if previous == nil {
                previous = new
            } else {
                previous?.next = new
                new.previous = previous
                previous = new
            }

            last = new
            nodes.append(new)
        }

        first?.previous = last
        last?.next = first
        node = first
    }

}
