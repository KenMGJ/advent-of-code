//
//  day16-input.swift
//  advent-of-code-2018
//
//  Created by Ken Giroux on 12/5/20.
//

import Foundation

let input_day16 = readInput("day16")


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
