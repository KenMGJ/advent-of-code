//
//  day14.swift
//  advent-of-code-2016
//
//  Created by Ken Giroux on 12/4/20.
//

import Foundation
import CryptoKit

extension String {
var MD5: String {
        let computed = Insecure.MD5.hash(data: self.data(using: .utf8)!)
        return computed.map { String(format: "%02hhx", $0) }.joined()
    }
}

class Day14: Challenge {
    
    let salt = "abc"
    
    func part1() {

        var hashes = [String]()
        for i in 0..<1000 {
            hashes.append("\(salt)\(i)")
        }
        
        var idx = 0
        var cnt = 0
        while cnt < 64 {
            hashes.append("\(salt)\(idx+1000)")
            if hasThreeInARow(hashes[idx]) {
                for i in (idx+1)...(idx+1000) {
                    if hasFiveInARow(hashes[i]) {
                        print("\(idx)")
                        cnt += 1
                        break
                    }
                }
            }
            idx += 1
        }
        
        print("\(idx)")
    }
    
    func hasThreeInARow(_ input: String) -> Bool {
        let pattern = #"(.)\1\1"#
        return input.range(of: pattern, options: .regularExpression) != nil
    }
    
    func hasFiveInARow(_ input: String) -> Bool {
        let pattern = #"(.)\1\1\1\1"#
        return input.range(of: pattern, options: .regularExpression) != nil
    }
    
    func part2() {
    }
}
