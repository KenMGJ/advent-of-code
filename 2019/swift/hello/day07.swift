//
//  day07.swift
//  hello
//
//  Created by Ken Giroux on 11/24/20.
//

import Foundation

extension Array {
	func decompose() -> (Iterator.Element, [Iterator.Element])? {
		guard let x = first else { return nil }
		return (x, Array(self[1..<count]))
	}
}

func between<T>(x: T, _ ys: [T]) -> [[T]] {
	guard let (head, tail) = ys.decompose() else { return [[x]] }
	return [[x] + ys] + between(x: x, tail).map { [head] + $0 }
}

func permutations<T>(xs: [T]) -> [[T]] {
	guard let (head, tail) = xs.decompose() else { return [[]] }
	return permutations(xs: tail).flatMap { between(x: head, $0) }
}

class Day07 {
	
	func run() {

		/*
		let input = """
		3,15,3,16,1002,16,10,16,1,16,15,15,4,15,99,0,0
		"""
		let phases = [0,1,2,3,4]

		let input = """
		3,23,3,24,1002,24,10,24,1002,23,-1,23,101,5,23,23,1,24,23,23,4,23,99,0,0
		"""
		let phases = [0,1,2,3,4]

		let input = """
		3,31,3,32,1002,32,10,32,1001,31,-2,31,1007,31,0,33,1002,33,7,33,1,33,31,31,1,32,31,31,4,31,99,0,0,0
		"""
		let phases = [0,1,2,3,4]
		*/
		
		let input = readInput("day07")
		var phases = [0,1,2,3,4]

		var max = 0
		
		for p in permutations(xs: phases) {
			let maxThrusterSignal = tryPhases(input: input, phases: p)
			if let i = maxThrusterSignal {
				if i > max {
					max = i
				}
			}
		}
		
		print("Part 1: \(max)")
		
		max = 0
		
		phases = [5,6,7,8,9]
		
		for p in permutations(xs: phases) {
			let maxThrusterSignal = part2(input: input, phases: p)
			if let i = maxThrusterSignal {
				if i > max {
					max = i
				}
			}
		}
		
		print("Part 2: \(max)")
	}
	
	func tryPhases(input: String, phases: [Int]) -> Int? {
		
		let outputLines = IntcodeOutput()
	
		var inputSignal = 0
	
		for phase in phases {

			let inputLines = IntcodeInput()
			inputLines.lines.append(String(phase))
			inputLines.lines.append(String(inputSignal))
		
			let machine = IntcodeMachine(input: input, inputLines: inputLines,
				outputLines: outputLines)
			machine.run()
		
			if let s = outputLines.lines.last {
				if let i = Int(s) {
					inputSignal = i
				}
			}
		}
		
		if let s = outputLines.lines.last {
			if let i = Int(s) {
				return i
			}
		}
		
		return nil
	}

	func part2(input: String, phases: [Int]) -> Int? {

		let inputSignal = 0

		// Amp A
		
		let inputA = IntcodeInput()
		inputA.lines.append(String(phases[0]))
		inputA.lines.append(String(inputSignal))

		let outputA = IntcodeOutput()
		let ampA = IntcodeMachine(input: input, inputLines: inputA, outputLines: outputA)

		// Amp B
		
		let inputB = IntcodeInput()
		inputB.lines.append(String(phases[1]))
		let outputB = IntcodeOutput()
		let ampB = IntcodeMachine(input: input, inputLines: inputB, outputLines: outputB)
		
		// Amp C
		
		let inputC = IntcodeInput()
		inputC.lines.append(String(phases[2]))
		let outputC = IntcodeOutput()
		let ampC = IntcodeMachine(input: input, inputLines: inputC, outputLines: outputC)

		// Amp D
		
		let inputD = IntcodeInput()
		inputD.lines.append(String(phases[3]))
		let outputD = IntcodeOutput()
		let ampD = IntcodeMachine(input: input, inputLines: inputD, outputLines: outputD)

		// Amp E
		
		let inputE = IntcodeInput()
		inputE.lines.append(String(phases[4]))
		let outputE = IntcodeOutput()
		let ampE = IntcodeMachine(input: input, inputLines: inputE, outputLines: outputE)
		
		while true {
			ampA.run()
			if let la = outputA.lines.last {
				inputB.lines.append(la)
				ampB.run()
				if let lb = outputB.lines.last {
					inputC.lines.append(lb)
					ampC.run()
					if let lc = outputC.lines.last {
						inputD.lines.append(lc)
						ampD.run()
						if let ld = outputD.lines.last {
							inputE.lines.append(ld)
							ampE.run()
							if let le = outputE.lines.last {
								if ampE.HALT {
									break
								}
								inputA.lines.append(le)
							}
						}
					}
				}
			}
		}
		
		if let last = outputE.lines.last {
			if let l = Int(last) {
				return l
			}
		}
		
		return nil
	}
}
