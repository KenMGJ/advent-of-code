//
//  day06.swift
//  advent-of-code-2022
//
//  Created by Ken Giroux on 12/5/22.
//

import Foundation

class Day06: Challenge {

    func part1() {
        print(findMarker(input_day06, size: 4))
    }

    func part2() {
        print(findMarker(input_day06, size: 14))
    }
    
    func findMarker(_ input: String, size: Int) -> Int {
        let lines = inputToCharArrayArray(input)
        
        for line in lines {
            for i in 0 ... line.count - size {
                var set: Set<Character> = Set()
                for j in 0 ..< size {
                    set.insert(line[i+j])
                }
                if set.count == size {
                    return i+size
                }
            }
        }
        
        return -1
    }
    
}
