//
//  day02.swift
//  hello
//
//  Created by Ken Giroux on 11/22/20.
//

import Foundation

class Day02 {
	
	func run() {

		let output = 19690720

		let input = readInput("day02")

		let machine = IntcodeMachine(input: input)
		machine.memory[1] = 12
		machine.memory[2] = 2
		machine.run()
		print("Part 1: \(machine.memory[0])")

		var found = false
		for i in (0...99) {
			if found {
				break
			}

			for j in (0...99) {
				let machine = IntcodeMachine(input: input)
				machine.memory[1] = i
				machine.memory[2] = j
				machine.run()
				if machine.memory[0] == output {
					print("Part 2: \((100 * i) + j)")
					found = false
					break
				}
			}
		}
	}
}

