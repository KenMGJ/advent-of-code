//
//  day12.swift
//  hello
//
//  Created by Ken Giroux on 11/26/20.
//

import Foundation
import simd

// GCD of two numbers:
func gcd(_ a: Int, _ b: Int) -> Int {
	var (a, b) = (a, b)
	while b != 0 {
		(a, b) = (b, a % b)
	}
	return abs(a)
}

// GCD of a vector of numbers:
func gcd(_ vector: [Int]) -> Int {
	return vector.reduce(0, gcd)
}

// LCM of two numbers:
func lcm(a: Int, b: Int) -> Int {
	return (a / gcd(a, b)) * b
}

// LCM of a vector of numbers:
func lcm(_ vector : [Int]) -> Int {
	return vector.reduce(1, lcm)
}

class Moon {
	var position: simd_int3
	var velocity = simd_int3(x: 0, y: 0, z: 0)
	
	init(position: simd_int3) {
		self.position = position
	}
	
	var description: String {
		return "pos=<x= \(position.x), y= \(position.y), z= \(position.z)>, vel=<x= \(velocity.x), y= \(velocity.y), z= \(velocity.z)>"
	}
	
	func potentialEnergy() -> Int32 {
		return abs(position.x) + abs(position.y) + abs(position.z)
	}
	
	func kineticEnergy() -> Int32 {
		return abs(velocity.x) + abs(velocity.y) + abs(velocity.z)
	}
	
	func energy() -> Int32 {
		return potentialEnergy() * kineticEnergy()
	}
	
	func eqX (_ other: Moon) -> Bool {
		return position.x == other.position.x && velocity.x == other.velocity.x
	}
	
	func eqY (_ other: Moon) -> Bool {
		return position.y == other.position.y && velocity.y == other.velocity.y
	}
	
	func eqZ (_ other: Moon) -> Bool {
		return position.z == other.position.z && velocity.z == other.velocity.z
	}
	
	static func arrayEqX(a: [Moon], b: [Moon]) -> Bool {
		if a.count != b.count {
			return false
		}

		for i in 0..<a.count {
			if !a[i].eqX(b[i]) {
				return false
			}
		}

		return true
	}
	
	static func arrayEqY(a: [Moon], b: [Moon]) -> Bool {
		if a.count != b.count {
			return false
		}

		for i in 0..<a.count {
			if !a[i].eqY(b[i]) {
				return false
			}
		}

		return true
	}
	
	static func arrayEqZ(a: [Moon], b: [Moon]) -> Bool {
		if a.count != b.count {
			return false
		}

		for i in 0..<a.count {
			if !a[i].eqZ(b[i]) {
				return false
			}
		}

		return true
	}
}

extension Moon: Equatable {
	static func == (lhs: Moon, rhs: Moon) -> Bool {
		return	lhs.position.x == rhs.position.x && lhs.position.y == rhs.position.y && lhs.position.z == rhs.position.z && lhs.velocity.x == rhs.velocity.x && lhs.velocity.y == rhs.velocity.y && lhs.velocity.z == rhs.velocity.z
	}
}

class Day12 {

	func run() {

		/*
		let input = """
		<x=-1, y=0, z=2>
		<x=2, y=-10, z=-7>
		<x=4, y=-8, z=8>
		<x=3, y=5, z=-1>
		"""
		
		let input = """
		<x=-8, y=-10, z=0>
		<x=5, y=5, z=10>
		<x=2, y=-7, z=3>
		<x=9, y=-8, z=-3>
		"""
		*/

		let input = """
		<x=3, y=2, z=-6>
		<x=-13, y=18, z=10>
		<x=-8, y=-1, z=13>
		<x=5, y=10, z=4>
		"""

		var moons = [Moon]()
		var initialMoons = [Moon]()
		
		for i in input.split(separator: "\n") {
			let s = String(i)
			
			let regex = try? NSRegularExpression(pattern: #"<x=(-?\d+), y=(-?\d+), z=(-?\d+)>"#, options: [])
			let nsrange = NSRange(s.startIndex..., in: s)

			let results = regex?.matches(in: s, options: [], range: nsrange)
			results.map { result in
				if !result.isEmpty {
					let r = result[0]

					let xRange = Range(r.range(at: 1), in: s)
					let yRange = Range(r.range(at: 2), in: s)
					let zRange = Range(r.range(at: 3), in: s)
					
					var x = ""
					if let xr = xRange {
						x = String(s[xr])
					}
					
					var y = ""
					if let yr = yRange {
						y = String(s[yr])
					}
					
					var z = ""
					if let zr = zRange {
						z = String(s[zr])
					}

					if let x0 = Int32(x), let y0 = Int32(y), let z0 = Int32(z) {

							let position = simd_int3(x: x0, y: y0, z: z0)

							moons.append(Moon(position: position))
							initialMoons.append(Moon(position: position))
					}
				}
			}
		}

		var step = 0
		
		print("After \(step) steps:")
		for moon in moons {
			print("\(moon.description)")
		}
		print("")

		// part 1
		// let STEPS = 1000
		// while step < STEPS {

		var xCount: Int?
		var yCount: Int?
		var zCount: Int?
		
		// part 2
		while true {
		
			var velocities = [simd_int3]()
			for moon in moons {
				velocities.append(moon.velocity)
			}

			// apply gravity
			for i in 0..<moons.count-1 {
				for j in i+1..<moons.count {
					let a = moons[i]
					let b = moons[j]
					
					if a.position.x < b.position.x {
						velocities[i].x += 1
						velocities[j].x -= 1
					} else if a.position.x > b.position.x {
						velocities[i].x -= 1
						velocities[j].x += 1
					}
					
					if a.position.y < b.position.y {
						velocities[i].y += 1
						velocities[j].y -= 1
					} else if a.position.y > b.position.y {
						velocities[i].y -= 1
						velocities[j].y += 1
					}
					
					if a.position.z < b.position.z {
						velocities[i].z += 1
						velocities[j].z -= 1
					} else if a.position.z > b.position.z {
						velocities[i].z -= 1
						velocities[j].z += 1
					}
				}
			}

			// apply velocity
			for i in 0..<moons.count {
				moons[i].velocity = velocities[i]
				moons[i].position.x += velocities[i].x
				moons[i].position.y += velocities[i].y
				moons[i].position.z += velocities[i].z
			}
			
			step += 1
			
			/*
			print("After \(step) steps:")
			var totalEnergy: Int32 = 0
			for moon in moons {
				let energy = moon.energy()
				totalEnergy += energy
				print("\(moon.description) \(energy)")
			}
			print("\(totalEnergy)")
			*/
			
			if xCount == nil && Moon.arrayEqX(a: moons, b: initialMoons) {
				xCount = step
			}
			
			if yCount == nil && Moon.arrayEqY(a: moons, b: initialMoons) {
				yCount = step
			}
			
			if zCount == nil && Moon.arrayEqZ(a: moons, b: initialMoons) {
				zCount = step
			}
			
			if xCount != nil && yCount != nil && zCount != nil {
				break
			}
		}
		
		if let x = xCount, let y = yCount, let z = zCount {
			let vals = [x, y, z]
			let l = lcm(vals)
			print("\(x) \(y) \(z) \(l)")
		}
	}

}

