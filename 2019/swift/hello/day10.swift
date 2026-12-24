//
//  day10.swift
//  hello
//
//  Created by Ken Giroux on 11/25/20.
//

import Foundation

class Asteroid {
	var x: Int
	var y: Int
	var oldX: Int?
	var oldY: Int?
	
	init(x: Int, y: Int) {
		self.x = x
		self.y = y
	}
	
	func angle(_ other: Asteroid) -> Double {
		let diffY = Double(other.y - y)
		let diffX = Double(other.x - x)

		var angle = atan2(diffY, diffX) * 180 / Double.pi
		if angle < 0 {
			angle += 360
		}
		
		return angle
	}
	
	var description: String {
		if let ox = oldX {
			if let oy = oldY {
				return "A(\(ox),\(oy)) r(\(x),\(y))"
			}
		}
		return "A(\(x),\(y))"
	}

	func dist(_ other: Asteroid) -> Double {
		let diffY = Double(other.y - y)
		let diffX = Double(other.x - x)
		
		return sqrt(pow(diffX,2) + pow(diffY,2))
	}
	
	func rebase(_ origin: Asteroid) {
		let oldX = x
		self.oldX = oldX
		oldY = y

		x = origin.y - y
		y = oldX - origin.x
	}
}

extension Asteroid: Equatable, Hashable {
	static func == (lhs: Asteroid, rhs: Asteroid) -> Bool {
		return lhs.x == rhs.x && lhs.y == rhs.y
	}
	
	func hash(into hasher: inout Hasher) {
		hasher.combine(x)
		hasher.combine(y)
	}
}

class Day10 {
	func run() {
		
		/*
		let input = """
		.#..#
		.....
		#####
		....#
		...##
		"""
		*/
		
		/*
		let input = """
		.#..##.###...#######
		##.############..##.
		.#.######.########.#
		.###.#######.####.#.
		#####.##.#.##.###.##
		..#####..#.#########
		####################
		#.####....###.#.#.##
		##.#################
		#####.##.###..####..
		..######..##.#######
		####.##.####...##..#
		.#####..#.######.###
		##...#.##########...
		#.##########.#######
		.####.#.###.###.#.##
		....##.##.###..#####
		.#.#.###########.###
		#.#.#.#####.####.###
		###.##.####.##.#..##
		"""
		*/

		let input = readInput("day10")


		var asteroids = [Asteroid]()
		
		var y = 0
		
		for i in input.split(separator: "\n") {
			let iArray = Array(i)

			var x = 0
			for a in iArray {
				if a == "#" {
					asteroids.append(Asteroid(x:x, y:y))
				}
				x += 1
			}
			y += 1
		}
		
		var asteroidSight = Dictionary<Asteroid, Set<Double>>()
		
		for i in 0..<asteroids.count {
			
			var positions = Set<Double>()
			
			let a0 = asteroids[i]

			for j in 0..<asteroids.count {
				if i != j {

					let a1 = asteroids[j]
					positions.insert(a0.angle(a1))
				}
			}
			
			asteroidSight[a0] = positions
		}
		
		var asteroid = asteroids[0]
		var count = 0
		
		for aSight in asteroidSight.enumerated() {
			let cnt = aSight.element.value.count
			if cnt > count {
				asteroid = aSight.element.key
				count = cnt
			}
		}
		
		print("\(asteroid.description) \(count)")
		
		for a in asteroids {
			if asteroid != a {
				a.rebase(asteroid)
			}
		}
		
		asteroid.oldX = asteroid.x
		asteroid.oldY = asteroid.y
		asteroid.x = 0
		asteroid.y = 0
		
		var astMap = Dictionary<Double, Set<Asteroid>>()
		
		for a in asteroids {
			if asteroid != a {
				let angle = asteroid.angle(a)
				
				if var ast = astMap[angle] {
					ast.insert(a)
					astMap[angle] = ast
				} else {
					var sa = Set<Asteroid>()
					sa.insert(a)
					astMap[angle] = sa
				}
			}
		}
		
		let keys = astMap.keys.sorted()

		var cnt = 0
		while cnt < 200 {
			for i in 0..<keys.count {
				let key = keys[i]
				if var ast = astMap[key] {
					if !ast.isEmpty {
						var closest: Asteroid?
						var minDist = Double.infinity
						for a in ast.enumerated() {
							let dist = asteroid.dist(a.element)
							if dist < minDist {
								closest = a.element
								minDist = dist
							}
						}
						if let c = closest {
							ast.remove(c)
							astMap[key] = ast
							if cnt == 199 {
								print("\(key+1) \(cnt)) \(c.description)")
								if let x = c.oldX {
									if let y = c.oldY {
										print("\(x * 100 + y)")
									}
								}
							}
						}
					}
				}
				cnt += 1
			}
		}
		
	}
}
