//
//  day15.swift
//  advent-of-code-2016
//
//  Created by Ken Giroux on 12/6/20.
//

import Foundation

struct Disc {
    let positions: Int
    let offset: Int
    
    func positionAtTime(_ time: Int) -> Int {
        return (time + offset) % positions
    }
}

class Day15: Challenge {

    /*
    let input = """
    Disc #1 has 5 positions; at time=0, it is at position 4.
    Disc #2 has 2 positions; at time=0, it is at position 1.
    """
     */
    
    let input_part1 = readInput("day15-1")
  
    let input_part2 = readInput("day15-2")
    
    let pattern = #"^Disc #(\d+) has (\d+) positions; at time=(\d+), it is at position (\d+).$"#
    
    func part1() {
        run(input_part1)
    }
    
    func run(_ input: String) {

        var discs = [Disc]()
        
        for i in inputToStringArray(input) {
            let parts = parseFromRegex(pattern: pattern, input: i, parts: 4)
            
            if let n = Int(parts[0]), let p = Int(parts[1]), let t = Int(parts[2]), let o = Int(parts[3]) {
                discs.insert(Disc(positions: p, offset: o - t), at: n - 1)
            }
        }

        var t = 0

        var found = false
        while !found {

            found = true
            
            var tt = t + 1
            for d in discs {
                if d.positionAtTime(tt) != 0 {
                    found = false
                    break
                }
                tt += 1
            }

            if !found {
                t += 1
            }
        }
        
        print("\(t)")
    }
    
    func part2() {
        run(input_part2)
    }

}
