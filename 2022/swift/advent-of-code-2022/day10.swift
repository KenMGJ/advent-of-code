//
//  day10.swift
//  advent-of-code-2022
//
//  Created by Ken Giroux on 12/9/22.
//

import Foundation

class Day10: Challenge {
    
    var cycle = 0
    var x = 1
    
    var signals: [Int] = []
    
    func part1() {
        let lines = inputToStringArray(input_day10)

        cycle = 0
        x = 1
        signals = []
        
        for line in lines {
            if line == "noop" {
                nextCyclePart1(nil)
            } else {
             
                let pattern = #"^addx (.*)$"#
                let parts = parseFromRegex(pattern: pattern, input: line, parts: 1)
                
                nextCyclePart1(nil)
                let n = Int(parts[0])
                nextCyclePart1(n!)
            }
            
        }
        
        print(signals.reduce(0, { x, y in x + y }))
    }
    
    let cycles = Set([20, 60, 100, 140, 180, 220])
    
    func nextCyclePart1(_ n: Int?) {
        
        cycle += 1
        
        if cycles.contains(cycle) {
            let strength = cycle * x
            signals.append(strength)
        }
        
        if n != nil {
            x += n!
        }
        
    }
    
    func part2() {
        let lines = inputToStringArray(input_day10)
        
        cycle = 0
        x = 1
        screen = initScreen()
        
        for line in lines {
            if line == "noop" {
                nextCyclePart2(nil)
            } else {
                
                let pattern = #"^addx (.*)$"#
                let parts = parseFromRegex(pattern: pattern, input: line, parts: 1)
                
                nextCyclePart2(nil)
                let n = Int(parts[0])
                nextCyclePart2(n!)
            }
        }
        
        for s in screen {
            for c in s {
                print(c, terminator: "")
            }
            print()
        }
    }
    
    var screen: [[Character]] = []

    func initScreen() -> [[Character]] {
        var screen: [[Character]] = []
        for _ in 1...6 {
            var line: [Character] = []
            for _ in 1...40 {
                line.append(".")
            }
            screen.append(line)
        }
        return screen
    }
    
    var pos = 0
    
    func nextCyclePart2(_ n: Int?) {
            
        cycle += 1
        
        let i = ( cycle - 1 ) / 40

        let left = x - 1
        let center = x
        let right = x + 1
        
        if pos == left || pos == center || pos == right {
            screen[i][pos] = "#"
        } else {
            screen[i][pos] = "."
        }
        
        if n != nil {
            x += n!
        }

        pos += 1
        if pos == 40 {
            pos = 0
        }
        
    }
    
}
