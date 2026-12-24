//
//  day06.swift
//  hello
//
//  Created by Ken Giroux on 11/22/20.
//

import Foundation

class Orbit {
	let parent: String
	let child: String
	
	init(parent: String, child: String) {
		self.parent = parent
		self.child = child
	}
	
	var description: String { return "Orbit \(parent) -> \(child)" }
}

extension Orbit: Equatable, Hashable {
	static func == (lhs: Orbit, rhs: Orbit) -> Bool {
		return lhs.parent == rhs.parent && lhs.child == rhs.child
	}
	
	func hash(into hasher: inout Hasher) {
		hasher.combine(parent)
		hasher.combine(child)
	}
}

class Day06 {

	var dict = [String: String]()

	func run() {

		let input = readInput("day06")
		
		let lines = input.split(separator: "\n")
		for line in lines {
			
			let l = line.split(separator: ")")
			let parent = String(l[0])
			let child = String(l[1])
	
			dict[child] = parent
		}

		print("\(dict)")
		
		var sum = 0
		for (k, _) in dict {
			sum += calculateOrbits(obj: k)
		}
		
		print("Part One: \(sum)")
		
		let youOrbits = findOrbits(name: "YOU")
		let sanOrbits = findOrbits(name: "SAN")
		let uniqueOrbits = youOrbits.symmetricDifference(sanOrbits)
			.filter({ $0.child != "YOU" && $0.child != "SAN" })

		print("Part Two: \(uniqueOrbits.count)")
	}
	
	var cache = [String: Int]()
	
	func calculateOrbits(obj: String) -> Int {
		
		if let o = cache[obj] {
			return o
		}
		
		if let child = dict[obj] {
			let orbits = 1 + calculateOrbits(obj: child)
			cache[obj] = orbits
			return orbits
		} else {
			return 0
		}
	}
	
	func findOrbits(name: String) -> Set<Orbit> {

		var sanOrbits = Set<Orbit>()
		
		var prev = name
		var curr = dict[prev]

		while let c = curr {
			sanOrbits.insert(Orbit(parent: c, child: prev))
			prev = c
			curr = dict[prev]
		}
		
		return sanOrbits
	}
}
