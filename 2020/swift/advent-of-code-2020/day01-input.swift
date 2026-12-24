//
//  day01-input.swift
//  advent-of-code-2020
//
//  Created by Ken Giroux on 12/4/20.
//

import Foundation

let input_day01_0 = """
1721
979
366
299
675
1456
"""

let input_day01 = readInput("day01")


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
