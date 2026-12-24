//
//  day08.swift
//  hello
//
//  Created by Ken Giroux on 11/24/20.
//

import Foundation

class Day08 {	
	func run() {
		
		/*
		let input = """
		123456789012
		"""
		*/
		
		let input = readInput("day08")
		
		let width = 25
		let height = 6
		
		var layers = [String]()
		
		var i = 0
		while i < input.count {
	
			let start = input.index(input.startIndex, offsetBy: i)
			let end = input.index(input.startIndex, offsetBy: i + (width * height))
			let range = start..<end

			let substring = input[range]
			layers.append(String(substring))
			
			i += (width * height)
		}
		
		var layer = 0
		var min = Int.max
		var cx = 0
		
		var image = Array.init(repeating: 2, count: width * height)
		
		for (i, l) in layers.enumerated() {
			let chrs = Array(l)
			
			let ints = chrs.map({ $0 == "2" ? 2 : $0 == "1" ? 1 : 0 })
			
			let cnt0 = ints.reduce(0, { x, y in x + ( y == 0 ? 1 : 0 ) })

			if cnt0 < min {
				layer = i + 1
				min = cnt0
				
				let cnt1 = ints.reduce(0, { x, y in x + ( y == 1 ? 1 : 0 ) })
				let cnt2 = ints.reduce(0, { x, y in x + ( y == 2 ? 2 : 0 ) })
				
				cx = cnt1 * cnt2
			}
			
			// part 2
			
			for (i, num) in ints.enumerated() {
				if image[i] == 2 {
					image[i] = num
				}
			}
		}

		print("\(layer) \(min) \(cx)")
		
		// 0 1 2 3       0  w = 4      (0 * 4) + 0 1 2 3
		// 4 5 6 7       1             (1 * 4) +
		// 8 9 10 11     2
		
		for h in 0..<height {
			for w in 0..<width {
				let p = image[h * width + w]
				print(p == 0 ? " " : "X", terminator: "")
			}
			print()
		}
	}
}
