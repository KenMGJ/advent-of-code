//
//  day21.swift
//  advent-of-code-2022
//
//  Created by Ken Giroux on 12/21/22.
//

import Foundation

class Day21: Challenge {

    var values: Dictionary<String, Int> = [:]
    var operations: Dictionary<String, String> = [:]

    func part1() {
        (values, operations) = parseInput(input_day21)
        print(getValue("root"))
    }

    func part2() {

        var i = 3665520865930 // found with manual binary search

        while true {
            values = [:]
            operations = [:]
            (values, operations) = parseInput(input_day21)

            values["humn"] = i
            var left = ""
            var right = ""

            if let op = operations["root"] {
                let pattern = #"^(.*) (.*) (.*)$"#
                let parts = parseFromRegex(pattern: pattern, input: op, parts: 3)

                left = parts[0]
                right = parts[2]
            }

            let root = getValue("root")
            let l = getValue(left)
            let r = getValue(right)

            print("\(i) \(root) \(l) \(r)")

            if l == r {
                break
            }
            i += 1
        }

        print(i) // to high: 3665520865942
    }

    func getValue(_ key: String) -> Int {
        if let v = values[key] {
            return v
        }

        var val = 0

        if let op = operations[key] {

            let pattern = #"^(.*) (.*) (.*)$"#
            let parts = parseFromRegex(pattern: pattern, input: op, parts: 3)

            let left = getValue(parts[0])
            let right = getValue(parts[2])

            switch parts[1] {
            case "+":
                val = left + right
            case "-":
                val = left - right
            case "*":
                val = left * right
            case "/":
                val = left / right
            default:
                val = 0
            }
        }

        values[key] = val
        return val
    }

    func parseInput(_ input: String) -> ( Dictionary<String, Int>, Dictionary<String, String>) {
        let lines = inputToStringArray(input)

        var vals: Dictionary<String, Int> = [:]
        var ops: Dictionary<String, String> = [:]

        for line in lines {
            let pattern = #"^(.*): (.*)$"#
            let parts = parseFromRegex(pattern: pattern, input: line, parts: 2)

            let key = parts[0]
            if let val = Int(parts[1]) {
                vals[key] = val
            } else {
                ops[key] = parts[1]
            }
        }

        return (vals, ops)
    }

}
