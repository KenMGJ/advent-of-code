//
//  day01.swift
//  advent-of-code-2022
//
//  Created by Ken Giroux on 12/1/22.
//

import Foundation

class Day01: Challenge {

    func part1() {

        let entries = inputToStringArray(input_day01)
        let calories = createDict(entries)
        let (_, maxCal) = getMax(calories)

        print(maxCal)
    }

    func createDict(_ entries: [String]) -> Dictionary<Int, Int> {

        var elf = 1
        var calories = Dictionary<Int, Int>()


        for e in entries {
            if e == "" {
                elf += 1
            } else {
                let cals = calories[elf] ?? 0
                calories[elf] = cals + (Int(e) ?? 0)
            }
        }

        return calories
    }

    func getMax(_ calories: Dictionary<Int, Int>) -> (Int, Int) {

        var maxElf = 0
        var maxCal = 0

        for (elf, cal) in calories {
            maxCal = max(maxCal, cal)
            if maxCal == cal {
                maxElf = elf
            }
        }

        return (maxElf, maxCal)
    }

    func part2() {

        let entries = inputToStringArray(input_day01)
        var calories = createDict(entries)

        var (maxElf, maxCal) = getMax(calories)
        var maxThreeCal = maxCal

        calories[maxElf] = nil
        (maxElf, maxCal) = getMax(calories)
        maxThreeCal += maxCal

        calories[maxElf] = nil
        (maxElf, maxCal) = getMax(calories)
        maxThreeCal += maxCal

        print(maxThreeCal)
    }
}
