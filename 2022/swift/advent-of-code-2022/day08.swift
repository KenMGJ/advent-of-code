//
//  day08.swift
//  advent-of-code-2022
//
//  Created by Ken Giroux on 12/6/22.
//

import Foundation

class Day08: Challenge {
    
    func part1() {
        let grid = toIntArrayArray(inputToCharArrayArray(input_day08))
        
        var visibleCount = 0
        
        for i in 0..<grid.count {
            let row = grid[i]
            for j in 0..<row.count {
                
                // Is visible?
                if i == 0 || j == 0 || i == grid.count - 1 || j == row.count - 1 {
                    visibleCount += 1
                } else {
                    
                    var visible = true
                    let height = grid[i][j]
                    
                    for u in 0..<i {
                        if grid[u][j] >= height {
                            visible = false
                        }
                    }
                    
                    if visible {
                        visibleCount += 1
                        continue
                    }
                    
                    visible = true
                    
                    for d in i+1..<grid.count {
                        if grid[d][j] >= height {
                            visible = false
                        }
                    }
                    
                    if visible {
                        visibleCount += 1
                        continue
                    }
                    
                    visible = true
                    
                    for l in 0..<j {
                        if grid[i][l] >= height {
                            visible = false
                        }
                    }
                    
                    if visible {
                        visibleCount += 1
                        continue
                    }
                    
                    visible = true
                    
                    for r in j+1..<row.count {
                        if grid[i][r] >= height {
                            visible = false
                        }
                    }
                    
                    if visible {
                        visibleCount += 1
                    }
                    
                }
            }
        }
        
        print(visibleCount)
        
    }
    
    func part2() {
        let grid = toIntArrayArray(inputToCharArrayArray(input_day08))
        
        var best = 0
        
        for i in 0..<grid.count {
            let row = grid[i]
            for j in 0..<row.count {
                
                let height = grid[i][j]
                
                var uScore = 0
                for u in (0..<i).reversed() {
                    uScore += 1
                    if grid[u][j] >= height {
                        break
                    }
                }
                
                var dScore = 0
                for d in i+1..<grid.count {
                    dScore += 1
                    if grid[d][j] >= height {
                        break
                    }
                }
                
                var lScore = 0
                for l in (0..<j).reversed() {
                    lScore += 1
                    if grid[i][l] >= height {
                        break
                    }
                }
                
                var rScore = 0
                for r in j+1..<row.count {
                    rScore += 1
                    if grid[i][r] >= height {
                        break
                    }
                }
                
                let score = uScore * dScore * lScore * rScore
                if best < score {
                    best = score
                }
                
            }
        }
        
        print(best)
    }

    func toIntArrayArray(_ caa: [[Character]]) -> [[Int]] {
        var arr: [[Int]] = []
        for i in 0..<caa.count {
            let arr0 = caa[i]
            var a: [Int] = []
            for j in 0..<arr0.count {
                a.append(Int(String(caa[i][j]))!)
            }
            arr.append(a)
        }
        return arr
    }
    
}
