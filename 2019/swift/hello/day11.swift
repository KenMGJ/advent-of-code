//
//  day11.swift
//  hello
//
//  Created by Ken Giroux on 11/26/20.
//

import Foundation

class Day11 {
	
	enum Color {
		case black, white
	}
	
	enum Direction {
		case up, right, down, left
		
		func turnRight() -> Direction {
			switch self {
			case .up:
				return .right
			case .right:
				return .down
			case .down:
				return .left
			case .left:
				return .up
			}
		}
		
		func turnLeft() -> Direction {
			switch self {
			case .up:
				return .left
			case .left:
				return .down
			case .down:
				return .right
			case .right:
				return .up
			}
		}
	}

	var currentPosition = Point(x:0, y:0)
	var currentDirection = Direction.up
	
	var panels = Dictionary<Point, Color>()
	
	func run() {
		
		let input = readInput("day11")
		
		let inputs = IntcodeInput()
		let outputs = IntcodeOutput()
		
		// Part 1:
		panels[currentPosition] = .black
		// Part 2:
		panels[currentPosition] = .white

		var minX = Int.max
		var maxX = Int.min
		var minY = Int.max
		var maxY = Int.min
		
		let machine = IntcodeMachine(input: input, inputLines: inputs, outputLines: outputs)
		
		while true {
			
			var color = 0
			if let p = panels[currentPosition] {
				if p == .white {
					color = 1
				}
			}
			inputs.lines.append(String(color))
			
			machine.run()
			
			if machine.HALT || outputs.lines.isEmpty {
				break
			}
			
			let outColor = outputs.lines.remove(at: 0)
			panels[currentPosition] = outColor == "1" ? .white : .black
			
			let direction = outputs.lines.remove(at: 0)
			currentDirection = direction == "1" ? currentDirection.turnRight() : currentDirection.turnLeft()

			var x = currentPosition.x
			if x < minX {
				minX = x
			} else if x > maxX {
				maxX = x
			}
			
			var y = currentPosition.y
			if y < minY {
				minY = y
			} else if y > maxY {
				maxY = y
			}
			
			switch currentDirection {
			case .up:
				y += 1
			case .right:
				x += 1
			case .down:
				y -= 1
			case .left:
				x -= 1
			}
			
			currentPosition = Point(x:x, y:y)
		}
		
		print("\(panels.count)")

		for y in (minY...maxY).reversed() {
			for x in minX...maxX {
				let point = Point(x:x, y:y)
				var chr = " "
				if let panel = panels[point] {
					if panel == .white {
						chr = "#"
					}
				}
				print(chr, terminator: "")
			}
			print()
		}
	}
}
