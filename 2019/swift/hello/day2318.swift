//
//  day2318.swift
//  hello
//
//  Created by Ken Giroux on 11/29/20.
//

import Foundation
import simd

struct Nanobot {
	let position: simd_int3
	let radius: Int
	
	func distance(_ o: Nanobot) -> Int32 {
		return abs(self.position.x - o.position.x) +
			abs(self.position.y - o.position.y) +
			abs(self.position.z - o.position.z)
	}
	
	func inRange(_ o: Nanobot) -> Bool {
		let dist = distance(o)
		return dist <= radius
	}
}

extension Nanobot: Equatable {
	static func == (lhs: Nanobot, rhs: Nanobot) -> Bool {
		return	lhs.position.x == rhs.position.x && lhs.position.y == rhs.position.y && lhs.position.z == rhs.position.z && lhs.radius == rhs.radius
	}
}

class Day2318 {
	func run() {
		
		/*
		let input = """
		pos=<0,0,0>, r=4
		pos=<1,0,0>, r=1
		pos=<4,0,0>, r=3
		pos=<0,2,0>, r=1
		pos=<0,5,0>, r=3
		pos=<0,0,3>, r=1
		pos=<1,1,1>, r=1
		pos=<1,1,2>, r=1
		pos=<1,3,1>, r=1
		"""
		*/
		
		let input = readInput("day2318")
		
		let pat = #"^pos=<(-?\d+),(-?\d+),(-?\d+)>, r=(\d+)$"#
		
		var bots = [Nanobot]()
		
		for i in input.split(separator: "\n") {
			let s = String(i)
			
			let regex = try? NSRegularExpression(pattern: pat, options: [])
			let nsrange = NSRange(s.startIndex..., in: s)

			let results = regex?.matches(in: s, options: [], range: nsrange)
			results.map { result in
				if !result.isEmpty {
					let res = result[0]

					let xRange = Range(res.range(at: 1), in: s)
					let yRange = Range(res.range(at: 2), in: s)
					let zRange = Range(res.range(at: 3), in: s)
					let rRange = Range(res.range(at: 4), in: s)
	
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

					var r = ""
					if let rr = rRange {
						r = String(s[rr])
					}

					if let x0 = Int32(x), let y0 = Int32(y), let z0 = Int32(z), let r0 = Int(r) {
						let position = simd_int3(x: x0, y: y0, z: z0)
						bots.append(Nanobot(position: position, radius: r0))
					}
				}
			}
		}

		var inRanges = [Int]()
		
		for bot in bots {
			var inRange = 0
			for other in bots {
				if bot.inRange(other) {
					inRange += 1
				}
			}
			inRanges.append(inRange)
		}
	
		print("\(inRanges)")
		
		var max = 0
		var idx = 0
		
		for i in 0..<bots.count {
			if inRanges[i] > max {
				max = inRanges[i]
				idx = i
			}
		}
		
		print("\(inRanges[idx])")
	}
}
