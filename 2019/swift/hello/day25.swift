//
//  day25.swift
//  hello
//
//  Created by Ken Giroux on 12/8/20.
//

import Foundation

extension StringProtocol {
	var asciiValues: [UInt8] { compactMap(\.asciiValue) }
}

class Day25 {
	
	let input = readInput("day25")

	func run() {
		
		let vmInput = IntcodeInput()
		let vmOutput = IntcodeOutput()
		
		let vm = IntcodeMachine(input: input, inputLines: vmInput, outputLines: vmOutput)

		while !vm.HALT {
			vm.run()

			for char in vmOutput.lines {
				if let i = Int(char) {
					if let c = UnicodeScalar(i) {
						print("\(c)", terminator: "")
					}
				}
			}
			
			let input = readLine()
			if let i = input {
				let chars = (i + "\n").asciiValues
				vmInput.lines = chars.map({ String($0) })
			} else {
				break
			}
		}
	}
}
