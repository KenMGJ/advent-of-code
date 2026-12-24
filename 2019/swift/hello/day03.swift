//
//  day03.swift
//  hello
//
//  Created by Ken Giroux on 11/22/20.
//

import Foundation

struct Point {
	var x: Int
	var y: Int
		
	func up() -> Point {
		return Point(x: x, y: y + 1)
	}
	
	func right() -> Point {
		return Point(x: x + 1, y: y)
	}
	
	func down() -> Point {
		return Point(x: x, y: y - 1)
	}
	
	func left() -> Point {
		return Point(x: x - 1, y: y)
	}
}

extension Point: Equatable, Hashable {
	static func == (lhs: Point, rhs: Point) -> Bool {
		return lhs.x == rhs.x && lhs.y == rhs.y
	}
	
	func hash(into hasher: inout Hasher) {
		hasher.combine(x)
		hasher.combine(y)
	}
}

class Day03 {
	
	let origin = Point(x: 0, y: 0)
	
	func run() {

		/*
		let input0 = """
		R75,D30,R83,U83,L12,D49,R71,U7,L72
		"""
		let input0 = """
		R98,U47,R26,D63,R33,U87,L62,D20,R33,U53,R51
		"""
		*/
		let input0 = readInput("day03-1")
		
		let wire0 = calculateAllPoints(input: input0)
		// print("wire0 : \(wire0)")

		/*
		let input1 = """
		U62,R66,U55,R34,D71,R55,D58,R83
		"""
		let input1 = """
		U98,R91,D20,R16,D67,R40,U7,R15,U6,R7
		"""
		*/
		let input1 = readInput("day03-2")
		
		let wire1 = calculateAllPoints(input: input1)
		// print("wire1 : \(wire1)")
		
		var crossed = [Point: Int]()
		for (point, step) in wire0 {
			if let step1 = wire1[point] {
				crossed[point] = step + step1
			}
		}
		
		var minDist: Int?
		for (point, _) in crossed {
			let dist = abs(point.x) + abs(point.y)
			if let m = minDist {
				if m >= dist {
					minDist = dist
				}
			} else {
				minDist = dist
			}
		}
		
		if let m = minDist {
			print("Part 1: \(m)")
		}

		let best = crossed.reduce(Int.max, { result, v in min(result, v.value) })
		print("Part 2: \(best)")
	}
	
	func calculateAllPoints(input: String) -> [Point: Int] {

		var point = origin
		var wire = [Point: Int]()
		
		var step = 0
		
		for i in input.split(separator: ",") {
			let index = i.index(i.startIndex, offsetBy: 1)
			let dir = i.prefix(upTo: index)
			let times = i.suffix(from: index)
			
			if let t = Int(times) {
				for _ in (1...t) {
					switch dir {
					case "U":
						point = point.up()
					case "R":
						point = point.right()
					case "L":
						point = point.left()
					case "D":
						point = point.down()
					default:
						print("error")
					}
					
					step += 1
					if wire[point] == nil {
						wire[point] = step
					}
				}
			}
		}
		
		return wire
	}
}
