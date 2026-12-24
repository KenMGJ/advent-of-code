//
//  day23-event2021.swift
//  advent-of-code-2022
//
//  Created by Ken Giroux on 12/8/22.
//

import Foundation

class Day23Event2021: Challenge {
    
    struct Amphipods: CustomStringConvertible {
        var name: String
        var energy: Int
        
        var description: String {
            return name
        }
    }
    
    func part1() {
        let lines = inputToStringArray(input_day23_event2021_0)
        print(lines)
    }
    
    func part2() {
    }
    
}
