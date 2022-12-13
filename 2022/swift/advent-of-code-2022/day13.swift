//
//  day13.swift
//  advent-of-code-2022
//
//  Created by Ken Giroux on 12/12/22.
//

import Foundation

class Day13: Challenge {

    func part1() {
        let pairs = parseInput(input_day13)
        let parsedPairs = parsePairs(pairs)

        var sum = 0
        for i in 0..<parsedPairs.count {
            let pair = parsedPairs[i]
            if Day13Node.isOrderCorrect(left: pair.left, right: pair.right) == Day13Order.correct {
                // print(i+1)
                sum += ( i + 1 )
            }
        }

        // 5185
        print(sum)
    }

    func part2() {
        var pairs = parseInput(input_day13)
        pairs.append(Pair(left: "[[2]]", right: "[[6]]"))

        let parsedPairs = parsePairs(pairs)
        let dividers = parsedPairs[parsedPairs.count-1]

        var all: [Day13Node] = []
        for pair in parsedPairs {
            all.append(pair.left)
            all.append(pair.right)
        }
        all.sort()

        var key = 1
        for i in 0..<all.count {
            if all[i] == dividers.left || all[i] == dividers.right {
                key *= (i + 1)
            }
        }
        print(key)
    }

    class Day13Node: Comparable, CustomStringConvertible {

        var value: Int?
        var originalValue: Int?
        var list: [Day13Node]
        var empty: Bool

        init() {
            self.value = nil
            self.originalValue = nil
            self.list = []
            self.empty = true
        }

        init(value: Int) {
            self.value = value
            self.originalValue = value
            self.list = []
            self.empty = false
        }

        init(list: [Day13Node]) {
            self.value = nil
            self.originalValue = nil
            self.list = list
            self.empty = false
        }

        func isInteger() -> Bool {
            return !empty && value != nil
        }

        func isList() -> Bool {
            return !empty && value == nil
        }

        func isEmpty() -> Bool {
            return empty
        }

        func convertToList() {
            let new: Day13Node = Day13Node(value: value!)
            list = [new]
            value = nil
        }

        public var description: String {
            if empty {
                return ""
            } else if let v = originalValue {
                return v.description
            } else {
                return list.description
            }
        }

        static func isOrderCorrect(left: Day13.Day13Node, right: Day13.Day13Node) -> Day13Order {

            if left.isInteger() && right.isInteger() {
                let lv = left.value!
                let rv = right.value!

                if lv == rv {
                    return Day13Order.equal
                } else if left.value! < right.value! {
                    return Day13Order.correct
                } else {
                    return Day13Order.incorrect
                }


            } else if left.isList() && right.isList() {
                let leftList = left.list
                let rightList = right.list

                for i in 0..<max(leftList.count, rightList.count) {
                    if i == leftList.count {
                        return Day13Order.correct
                    } else if i == rightList.count {
                        return Day13Order.incorrect
                    }

                    let isCorrect = isOrderCorrect(left: leftList[i], right: rightList[i])

                    if isCorrect == Day13Order.equal {
                        continue
                    } else {
                        return isCorrect
                    }
                }
            } else if left.isInteger() {
                left.convertToList()
                return isOrderCorrect(left: left, right: right)
            } else {
                right.convertToList()
                return isOrderCorrect(left: left, right: right)
            }

            return Day13Order.equal
        }

        static func == (lhs: Day13.Day13Node, rhs: Day13.Day13Node) -> Bool {
            let order = isOrderCorrect(left: lhs, right: rhs)
            return order == Day13Order.equal
        }

        static func < (lhs: Day13.Day13Node, rhs: Day13.Day13Node) -> Bool {
            let order = isOrderCorrect(left: lhs, right: rhs)
            return order == Day13Order.correct
        }
    }

    enum Day13Order {
        case correct
        case equal
        case incorrect
    }



    func parsePairs(_ pairs: [Pair<String>]) -> [Pair<Day13Node>] {
        var newPairs: [Pair<Day13Node>] = []
        for pair in pairs {
            newPairs.append(parsePair(pair))
        }
        return newPairs
    }

    func parsePair(_ pair: Pair<String>) -> Pair<Day13Node> {

        let left: Day13Node = parseSide(pair.left)
        let right: Day13Node = parseSide(pair.right)

        return Pair(left: left, right: right)
    }

    func parseSide(_ side: String) -> Day13Node {
        var list: [Day13Node] = []

        let chars = Array(side)

        var i = 1
        var num = ""

        while i < chars.count-1 {
            let char = chars[i]
            if char == "[" {

                // find matching ]
                var j = i + 1
                var openCount = 0
                while true {
                    let charJ = chars[j]
                    if charJ == "]" {
                        if openCount == 0 {

                            // Call parseSide on it

                            var sub = ""
                            for k in i...j {
                                sub += String(chars[k])
                            }
                            list.append(parseSide(sub))

                            i = j + 1
                            break

                        } else {
                            openCount -= 1
                        }
                    } else if charJ == "[" {
                        openCount += 1
                    }
                    j += 1
                }

            } else {

                // find comma
                let charsI = chars[i]
                if charsI == "]" {
                    list.append(Day13Node())
                } else if charsI == "," {
                    if num != "" {
                        list.append(Day13Node(value: Int(num)!))
                        num = ""
                    }
                } else {
                    num += String(chars[i])
                }
                i += 1
            }
        }
        if num != "" {
            list.append(Day13Node(value: Int(num)!))
        }

        return Day13Node(list: list)
    }

    func parseInput(_ input: String) -> [Pair<String>] {
        let lines = inputToStringArray(input)

        var pairs: [Pair<String>] = []

        var left: String?
        var right: String?

        for line in lines {
            if line == "" {
                pairs.append(Pair(left: left!, right: right!))
                left = nil
                right = nil
            } else if left == nil {
                left = line
            } else {
                right = line
            }
        }
        pairs.append(Pair(left: left!, right: right!))

        return pairs
    }

}
