//
//  day2518.swift
//  hello
//
//  Created by Ken Giroux on 11/28/20.
//

import Foundation

class Star: Equatable, Hashable {
	let a: Int
	let b: Int
	let c: Int
	let d: Int

	init(a: Int, b: Int, c: Int, d: Int) {
		self.a = a
		self.b = b
		self.c = c
		self.d = d
	}
	
	var nearby = Set<Star>()

	func distance(_ o: Star) -> Int {
		return abs(self.a - o.a) + abs(self.b - o.b) + abs(self.c - o.c) + abs(self.d - o.d)
	}
	
	static func == (lhs: Star, rhs: Star) -> Bool {
		return lhs.a == rhs.a && lhs.b == rhs.b && lhs.c == rhs.c && lhs.d == rhs.d
	}
	
	func hash(into hasher: inout Hasher) {
		hasher.combine(a)
		hasher.combine(b)
		hasher.combine(c)
		hasher.combine(d)
	}

	var description: String { return "a:\(a) b:\(b) c:\(c) d:\(d) n:\(nearby)" }
	
	func findNear(_ star: Star) -> Star? {
		if self.distance(star) <= 3 {
			return self
		}
		
		for n in nearby {
			if let s = n.findNear(star) {
				return s
			}
		}
		
		return nil
	}
	
	func addNear(_ star: Star) {
		self.nearby.insert(star)
	}
}

struct LinkCount {
	let after: Int
	let behind: Int
	
	func isStart() -> Bool {
		return behind == 0 && after > 0
	}
}

class Day2518 {
	func run() {
		
		/*
		let input = """
		0,0,0,0
		3,0,0,0
		0,3,0,0
		0,0,3,0
		0,0,0,3
		0,0,0,6
		9,0,0,0
		12,0,0,0
		"""
		*/
		
		/*
		let input = """
		-1,2,2,0
		0,0,2,-2
		0,0,0,-2
		-1,2,0,0
		-2,-2,-2,2
		3,0,2,-1
		-1,3,2,2
		-1,0,-1,0
		0,2,1,-2
		3,0,0,0
		"""
		*/

		/*
		let input = """
		1,-1,0,1
		2,0,-1,0
		3,2,-1,0
		0,0,3,1
		0,0,-1,-1
		2,3,-2,0
		-2,2,0,0
		2,-2,0,-1
		1,-1,0,-1
		3,2,0,2
		"""
		*/
		
		/*
		let input = """
		1,-1,-1,-2
		-2,-2,0,1
		0,2,1,3
		-2,3,-2,1
		0,2,3,-2
		-1,-1,1,-2
		0,-2,-1,0
		-2,2,3,-1
		1,2,2,0
		-1,-2,0,-2
		"""
		*/
		
		let input = readInput("day2518")
		
		var stars = [Star]()
		
		for inp in input.split(separator: "\n") {
			let i = inp.split(separator: ",")
			if let a = Int(String(i[0])), let b = Int(String(i[1])), let c = Int(String(i[2])), let d = Int(String(i[3])) {
				stars.append(Star(a: a, b: b, c: c, d: d))
			}
		}

		var constellations = Set<Star>()

		for star in stars {
			for other in constellations {
				if other.findNear(star) != nil {
					constellations.remove(other)
					star.addNear(other)
				}
			}
			constellations.insert(star)
		}
		
		print("\(constellations.count)")
	}
}
