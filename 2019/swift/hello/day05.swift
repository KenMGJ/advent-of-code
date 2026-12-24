//
//  day05.swift
//  hello
//
//  Created by Ken Giroux on 11/22/20.
//

import Foundation

class Day05 {
	
	func run() {

		let input = readInput("day05")

		let machine = IntcodeMachine(input: input)
		machine.run()
	}
}
