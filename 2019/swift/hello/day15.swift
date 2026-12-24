//
//  day15.swift
//  hello
//
//  Created by Ken Giroux on 12/8/20.
//

import Foundation

class Day15 {

	let input = readInput("day15")
	
	func run() {

		var paths = [[1],[2],[3],[4]]
		var count = 0
		
		var found = false
		while !found {
			var newPaths = [[Int]]()

			for path in paths {
				switch tracePath(path) {
				case 1:
					if path.last != 2 {
						var p = path
						p.append(1)
						newPaths.append(p)
					}
					if path.last != 1 {
						var p = path
						p.append(2)
						newPaths.append(p)
					}
					if path.last != 4 {
						var p = path
						p.append(3)
						newPaths.append(p)
					}
					if path.last != 3 {
						var p = path
						p.append(4)
						newPaths.append(p)
					}
				case 2:
					found = true
				default:
					break
				}
				
				if found {
					break
				}
			}
			
			paths = newPaths
			count += 1
		}
		
		print("\(count) \(paths)")
	}
	
	func tracePath(_ path: [Int]) -> Int {
		
		let ii = IntcodeInput()
		for p in path {
			ii.lines.append(String(p))
		}

		let io = IntcodeOutput()
		
		let vm = IntcodeMachine(input: input, inputLines: ii, outputLines: io)
		
		while !vm.HALT {
			vm.run()
			
			if let out = io.lines.last {
				if out == "0" {
					return 0
				} else if out == "2" {
					print("\(path)")
					return 2
				}
			}

			if ii.lines.isEmpty {
				return 1
			}
		}
		
		return -1
	}
	
}
