//
//  intcode.swift
//  hello
//
//  Created by Ken Giroux on 11/22/20.
//

import Foundation

class IntcodeInput {
	var lines = [String]()
}

class IntcodeOutput {
	var lines = [String]()
}

class IntcodeMachine {

	var HALT = false
	var SLEEP = false

	var memory = Array.init(repeating: 0, count: 65536)
	var ptr = 0
	var relativeBase = 0
	
	var inputLines: IntcodeInput?
	var outputLines: IntcodeOutput?
	
	enum ParameterMode {
		case position
		case immediate
		case relative
	}
	
	init(input: String) {
		load(input: input)
	}

	init(input: String, inputLines: IntcodeInput, outputLines: IntcodeOutput) {
		load(input: input)
		self.inputLines = inputLines
		self.outputLines = outputLines
	}

	private func load(input: String) {
		
		var i = 0
		
		for inp in input.split(separator: ",") {
			if let byte = Int(inp) {
				memory[i] = byte
				i += 1
			}
		}
	}

	func run() {

		HALT = false
		SLEEP = false

		while !(HALT || SLEEP) {

			let instruction = memory[ptr] % 100

			var mode1 = ParameterMode.position
			var mode2 = ParameterMode.position
			var mode3 = ParameterMode.position
			
			var modes = memory[ptr] / 100
			if modes >= 200 {
				mode3 = ParameterMode.relative
				modes -= 200
			} else if modes >= 100 {
				mode3 = ParameterMode.immediate
				modes -= 100
			}
			
			if modes >= 20 {
				mode2 = ParameterMode.relative
				modes -= 20
			} else if modes >= 10 {
				mode2 = ParameterMode.immediate
				modes -= 10
			}

			if modes == 2 {
				mode1 = ParameterMode.relative
			} else if modes == 1 {
				mode1 = ParameterMode.immediate
			}
			
			switch instruction {
			
			// add
			case 1:
				let val = readMemory(ptr: ptr+1, mode: mode1) + readMemory(ptr: ptr+2, mode: mode2)
				writeMemory(ptr: ptr+3, val: val, mode: mode3)
				ptr += 4
				
			// multiply
			case 2:
				let val = readMemory(ptr: ptr+1, mode: mode1) * readMemory(ptr: ptr+2, mode: mode2)
				writeMemory(ptr: ptr+3, val: val, mode: mode3)
				ptr += 4

			// input
			case 3:
				
				var line: String?
				
				if let i = inputLines {
					if i.lines.isEmpty {
						SLEEP = true
						break
					}
					line = i.lines.remove(at: 0)
				} else {
					print("? ", terminator: " ")
					line = readLine()
				}

				if let i = Int(line!) {
					writeMemory(ptr: ptr+1, val: i, mode: mode1)
				}
				ptr += 2

			// output
			case 4:
				
				let line = readMemory(ptr: ptr+1, mode: mode1)
				
				if let o = outputLines {
					o.lines.append(String(line))
				} else {
					print(line)
				}
				ptr += 2

			// jmp if true
			case 5:
				let val = readMemory(ptr: ptr+1, mode: mode1)
				if val != 0 {
					ptr = readMemory(ptr: ptr+2, mode: mode2)
				} else {
					ptr += 3
				}

			// jmp if false
			case 6:
				let val = readMemory(ptr: ptr+1, mode: mode1)
				if val == 0 {
					ptr = readMemory(ptr: ptr+2, mode: mode2)
				} else {
					ptr += 3
				}

			// less than
			case 7:
				let lt = readMemory(ptr: ptr+1, mode: mode1) < readMemory(ptr: ptr+2, mode: mode2)
				writeMemory(ptr: ptr+3, val: lt ? 1 : 0, mode: mode3)
				ptr += 4

			// equals
			case 8:
				let eq = readMemory(ptr: ptr+1, mode: mode1) == readMemory(ptr: ptr+2, mode: mode2)
				writeMemory(ptr: ptr+3, val: eq ? 1 : 0, mode: mode3)
				ptr += 4

			// adjust relative base
			case 9:
				let val = readMemory(ptr: ptr+1, mode: mode1)
				relativeBase += val
				ptr += 2
	
			// halt
			case 99:
				HALT = true

			// noop for now
			default:
				ptr += 1

			}
		}
	}
	
	func readMemory(ptr: Int, mode: ParameterMode) -> Int {
		
		switch mode {
		case ParameterMode.relative:
			return memory[memory[ptr]+relativeBase]
		case ParameterMode.position:
			return memory[memory[ptr]]
		case ParameterMode.immediate:
			return memory[ptr]
		}
	}
	
	func writeMemory(ptr: Int, val: Int, mode: ParameterMode) {

		switch mode {
		case ParameterMode.relative:
			memory[memory[ptr]+relativeBase] = val
		case ParameterMode.position:
			memory[memory[ptr]] = val
		case ParameterMode.immediate:
			memory[ptr] = val
		}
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
