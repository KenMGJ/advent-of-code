//
//  day16.swift
//  advent-of-code-2016
//
//  Created by Ken Giroux on 12/6/20.
//

import Foundation

extension String {
    var reversed: String {
        return String(self.reversed())
    }
    
    var inverted: String {
        return self.replacingOccurrences(of: "0", with: "@").replacingOccurrences(of: "1", with: "0").replacingOccurrences(of: "@", with: "1")
    }
    
    func generateRandomData(toFillDiskOfSize size: Int) -> String {
        var data = self
        
        while data.count < size {
            data = data + "0" + data.reversed.inverted
        }

        let end = data.index(data.startIndex, offsetBy: size)
        return String(data[data.startIndex..<end])
    }
    
    var checksum: String {
        var checksum = ""
        
        let characterArray = Array(self)
        
        for i in stride(from: 0, through: characterArray.count - 1, by: 2) {
            if characterArray[i] == characterArray[i + 1] {
                checksum += "1"
            }
            else {
                checksum += "0"
            }
        }

        if checksum.count % 2 == 0 {
            return checksum.checksum
        }
        
        return checksum
    }
}

class Day16: Challenge {
    
    /*
    let initialState = "10000"
    let length = 20
     */
 
    let initialState = "11110010111001001"
    let length_part1 = 272
    let length_part2 = 35651584
    
    func part1() {
        let result = initialState.generateRandomData(toFillDiskOfSize: length_part1).checksum
        print("\(result)")
    }

    func part2() {
        let result = initialState.generateRandomData(toFillDiskOfSize: length_part2).checksum
        print("\(result)")
    }

}
