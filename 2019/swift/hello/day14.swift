//
//  day14.swift
//  hello
//
//  Created by Ken Giroux on 11/28/20.
//

import Foundation

struct Term {
	var quantity: Int
	var term: String
}

extension Term: Equatable, Hashable {
	static func == (lhs: Term, rhs: Term) -> Bool {
		return lhs.quantity == rhs.quantity && lhs.term == rhs.term
	}
	
	func hash(into hasher: inout Hasher) {
		hasher.combine(quantity)
		hasher.combine(term)
	}
}

struct TermSet {
	var quantity: Int
	var term: Set<Term>
}

class Day14 {
	
	func run() {
		
		let input = """
		10 ORE => 10 A
		1 ORE => 1 B
		7 A, 1 B => 1 C
		7 A, 1 C => 1 D
		7 A, 1 D => 1 E
		7 A, 1 E => 1 FUEL
		"""
		
		var reactions = Dictionary<String, TermSet>()
		
		for i in input.split(separator: "\n") {
			let s = String(i)
			
			let regex = try? NSRegularExpression(pattern: #"^(.*) => (.*)$"#, options: [])
			let nsrange = NSRange(s.startIndex..., in: s)

			let results = regex?.matches(in: s, options: [], range: nsrange)
			results.map { result in
				if !result.isEmpty {
					let res = result[0]

					let lRange = Range(res.range(at: 1), in: s)
					let rRange = Range(res.range(at: 2), in: s)

					var left = ""
					if let lr = lRange {
						left = String(s[lr])
					}

					var terms = Set<Term>()
					
					for lterm in left.split(separator: ",") {
						let ltrim = lterm.trimmingCharacters(in: NSCharacterSet.whitespaces)

						let lt = ltrim.split(separator: " ")
						if let l = Int(String(lt[0])) {
							terms.insert(Term(quantity: l, term: String(lt[1])))
						}
					}
	
					var right = ""
					if let rr = rRange {
						right = String(s[rr])
					}
					
					let rs = right.split(separator: " ")
					if let r = Int(String(rs[0])) {
						reactions[String(rs[1])] = TermSet(quantity: r, term: terms)
					}
				}
			}
		}
		
		print("\(reactions)")
	}

}

// 1 FUEL
// 7A + 1E
// 7A + 7A + 1D
// 7A + 7A + 7A + 1C
// 7A + 7A + 7A + 7A + 1B
// 7A + 7A + 7A + 7A + 1 ORE
