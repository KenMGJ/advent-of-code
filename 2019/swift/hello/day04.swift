//
//  day04.swift
//  hello
//
//  Created by Ken Giroux on 11/22/20.
//

import Foundation

class Day04 {
	
	func run() {

		let start = 108457
		let end = 562041
		
		let passwords0 = (start...end).filter({
			hasDouble(s: String($0), exactlyTwo: false)
		})
		.filter({
			isIncreasing(s: String($0))
		})
		
		print("Passwords: \(passwords0.count)")

		let passwords1 = (start...end).filter({
			hasDouble(s: String($0), exactlyTwo: true)
		})
		.filter({
			isIncreasing(s: String($0))
		})
		
		print("Passwords: \(passwords1.count)")

	}
	
	func isIncreasing(s: String) -> Bool {
		for i in (0...s.count-2) {
			let a = s[s.index(s.startIndex, offsetBy: i)]
			let b = s[s.index(s.startIndex, offsetBy: i+1)]
			if a > b {
				return false
			}
		}
		
		return true
	}
	
	func hasDouble(s: String, exactlyTwo: Bool) -> Bool {

		let chars = Array(s)

		var hasDouble = false
		
		var start = 0
		while start < chars.count {
			let times = howManyTimes(chars: chars, start: start)
			if ( exactlyTwo && times == 2 ) || (!exactlyTwo && times >= 2) {
				hasDouble = true
			}
			start += times
		}
		
		return hasDouble
	}
	
	func howManyTimes(chars: [Character], start: Int) -> Int {
		let c = chars[start]
		var times = 1

		while start + times < chars.count && chars[start + times] == c {
			times += 1
		}
		
		return times
	}
}
