//
//  day11.swift
//  advent-of-code-2016
//
//  Created by Ken Giroux on 12/6/20.
//

import Foundation

struct Generator {
    let type: String
    
    func isCompatible(_ chip: Microchip) -> Bool {
        return type == chip.type
    }
}

struct Microchip {
    let type: String
    
    func isCompatible(_ gen: Generator) -> Bool {
        return gen.isCompatible(self)
    }
}

extension Generator: Equatable, Hashable {
    static func == (lhs: Generator, rhs: Generator) -> Bool {
        return lhs.type == rhs.type
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(type)
    }
}

extension Microchip: Equatable, Hashable {
    static func == (lhs: Microchip, rhs: Microchip) -> Bool {
        return lhs.type == rhs.type
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(type)
    }
}

struct Floor {
    var generators = Set<Generator>()
    var microchips = Set<Microchip>()
}

class Day11: Challenge {
    
    let input = readInput("day11")
    
    var floors = [Floor]()
    
    func part1() {

        floors = [Floor]()
        floors[0].microchips.insert(Microchip(type: "hydrogen"))
        floors[0].microchips.insert(Microchip(type: "lithium"))
        floors[1].generators.insert(Generator(type: "hydrogen"))
        floors[2].generators.insert(Generator(type: "lithium"))
        
        var steps = 0
        
        for (idx, floor) in floors.enumerated() {
            for generator in floor.generators {
                steps += nextFloor(idx, generator)
            }
        }
    }
    
    func nextFloor(_ idx: Int, _ generator: Generator) -> Int {
        if idx + 1 == floors.count {
            return 0
        }

        if let m = floors[idx].microchips.first(where: { $0.isCompatible(generator) }) {
            floors[idx].microchips.remove(m)
            floors[idx+1].microchips.insert(m)
            floors[idx].generators.remove(generator)
            floors[idx+1].generators.insert(generator)
            return 1
        }
        return 0
    }
    
    func part2() {
    }
    

}


/// Puzzle inputs live in input/ beside the Xcode project and are not committed,
/// because Advent of Code asks that inputs not be shared. Download yours from adventofcode.com.
func readInput(_ name: String, file: String = #filePath) -> String {
    let project = URL(fileURLWithPath: file).deletingLastPathComponent().deletingLastPathComponent()
    let url = project.appendingPathComponent("input").appendingPathComponent(name + ".txt")
    guard let text = try? String(contentsOf: url, encoding: .utf8) else {
        fatalError("Missing puzzle input: \(url.path)")
    }
    return text.hasSuffix("\n") ? String(text.dropLast()) : text
}
