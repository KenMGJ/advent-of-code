//
//  day25.swift
//  advent-of-code-2022
//
//  Created by Ken Giroux on 12/25/22.
//

import Foundation

class Day25: Challenge {

    func part1() {
        let snafu = parseInput(input_day25)
        print(intToSnafu(snafu.reduce(0, { x, y in x + y })))
    }

    let digitToSnafuDigit: Dictionary<Int, String> = [-1: "-", -2: "=", 0: "0", 1: "1", 2: "2"]

    func intToSnafu(_ n: Int) -> String {

        if n == 0 {
            return ""
        }

        let m = n % 5
        switch m {
        case 0, 1, 2:
            return intToSnafu(n / 5) + (digitToSnafuDigit[m] ?? "")
        case 3, 4:
            return intToSnafu((n / 5) + 1) + (digitToSnafuDigit[m - 5] ?? "")
        default:
            return ""
        }

    }

    func snafuToInt(_ s: String) -> Int {

        var n = 0

        var i = 0
        for c in s.reversed() {

            var c0: Int
            switch c {
            case "-":
                c0 = -1
            case "=":
                c0 = -2
            default:
                c0 = Int(String(c))!
            }

            let d = c0 * Int(truncating: NSDecimalNumber(decimal: pow(5, i)))
            n += d
            i += 1
        }

        return n
    }

    func parseInput(_ input: String) -> [Int] {
        return inputToStringArray(input).map { snafuToInt($0) }
    }

    func part2() {
    }

}
