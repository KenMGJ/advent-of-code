//
//  day09.swift
//  hello
//
//  Created by Ken Giroux on 11/24/20.
//

import Foundation

class Day09 {
	func run() {
		
		/*
		let input = """
		109,1,204,-1,1001,100,1,100,1008,100,16,101,1006,101,0,99
		"""
		*/
		/*
		let input = """
		104,1125899906842624,99
		"""
		*/

		let input = readInput("day09")
		
		// let inputLines = IntcodeInput()
		// inputLines.lines.append("1")
		
		// let outputLines = IntcodeOutput()
		
		// let machine = IntcodeMachine(input: input, inputLines: inputLines, outputLines: outputLines)
		let machine = IntcodeMachine(input: input)
		machine.run()
		
		// print("\(outputLines.lines)")
	}
}
