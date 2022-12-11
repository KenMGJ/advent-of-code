//
//  day11.swift
//  advent-of-code-2022
//
//  Created by Ken Giroux on 12/9/22.
//

import Foundation

class Day11: Challenge {
    
    class Monkey {
        var items: [Int]
        var operation: String
        var divisibleBy: Int
        var trueMonkey: Int
        var falseMonkey: Int
        
        init(items: [Int], operation: String, divisibleBy: Int, trueMonkey: Int, falseMonkey: Int) {
            self.items = items
            self.operation = operation
            self.divisibleBy = divisibleBy
            self.trueMonkey = trueMonkey
            self.falseMonkey = falseMonkey
        }
    }
    
    
    func part1() {
        let lines = inputToStringArray(input_day11)
        let monkeys = parseMonkeys(lines)
        
        var counts: Dictionary<Int, Int> = [:]
        for i in 0..<monkeys.count {
            counts[i] = 0
        }
        
        for _ in 1...20 {
            for i in 0..<monkeys.count {
                let monkey = monkeys[i]
                
                for item in monkey.items {
                    
                    let op = monkey.operation.replacingOccurrences(of: "old", with: String(item))
                    let expn = NSExpression(format: op)
                    let val = expn.expressionValue(with: nil, context: nil)
                    
                    let worry = Int("\(val!)")! / 3
                    
                    if worry % monkey.divisibleBy == 0 {
                        monkeys[monkey.trueMonkey].items.append(worry)
                    } else {
                        monkeys[monkey.falseMonkey].items.append(worry)
                    }
                    
                    counts[i] = counts[i]! + 1
                }
                
                monkey.items = []
            }
        }
        
        // print(monkeys)

        var max0 = -1
        for v in counts.values {
            if v > max0 {
                max0 = v
            }
        }
        
        var max1 = -1
        for v in counts.values {
            if v > max1 && v < max0 {
                max1 = v
            }
        }
        
        print(max0 * max1)
    }
 
    func parseMonkeys(_ lines: [String]) -> [Monkey] {
        
        var monkeys: [Monkey] = []
        
        var monkey = -1
        var items: [Int] = []
        var operation = ""
        var divisibleBy = 0
        var trueMonkey = 0
        var falseMonkey = 0
        
        for line in lines {
            
            if line.starts(with: "Monkey") {
                if monkey != -1 {
                    monkeys.append(Monkey(items: items, operation: operation, divisibleBy: divisibleBy, trueMonkey: trueMonkey, falseMonkey: falseMonkey))
                }
                
                let pattern = #"(\d+)"#
                let parts = parseFromRegex(pattern: pattern, input: line, parts: 1)
                monkey = Int(parts[0])!
                
                items = []
                operation = ""
                divisibleBy = 0
                trueMonkey = 0
                falseMonkey = 0
                
            } else if line.contains("Starting items") {
                
                let pattern = #"items: (.*)$"#
                let parts = parseFromRegex(pattern: pattern, input: line, parts: 1)
                
                let startingItems = parts[0]
                for ipt in startingItems.components(separatedBy: ", ") {
                    if let i = Int(String(ipt)) {
                        items.append(i)
                    }
                }
                
                
            } else if line.contains("Operation") {
                
                let pattern = #"new = (.*)$"#
                let parts = parseFromRegex(pattern: pattern, input: line, parts: 1)
                
                operation = parts[0]
                
            } else if line.contains("  Test:") {
                
                let pattern = #"divisible by (\d+)$"#
                let parts = parseFromRegex(pattern: pattern, input: line, parts: 1)
                
                divisibleBy = Int(parts[0])!
                
            } else if line.contains("If true") {
                
                let pattern = #"monkey (\d+)$"#
                let parts = parseFromRegex(pattern: pattern, input: line, parts: 1)
                
                trueMonkey = Int(parts[0])!
                
            } else if line.contains("If false") {
                
                let pattern = #"throw to monkey (\d+)$"#
                let parts = parseFromRegex(pattern: pattern, input: line, parts: 1)
                
                falseMonkey = Int(parts[0])!
                
            }
        }
        
        monkeys.append(Monkey(items: items, operation: operation, divisibleBy: divisibleBy, trueMonkey: trueMonkey, falseMonkey: falseMonkey))

        return monkeys
    }
    
    func part2() {
        
        let lines = inputToStringArray(input_day11)
        let monkeys = parseMonkeys(lines)
        
        var counts: Dictionary<Int, Int> = [:]
        for i in 0..<monkeys.count {
            counts[i] = 0
        }
        
        let cm = monkeys.reduce(1, { x, y in x * y.divisibleBy })
        
        for _ in 1...10000 {
            for i in 0..<monkeys.count {
                let monkey = monkeys[i]
                
                for item in monkey.items {
                    
                    let op = monkey.operation.replacingOccurrences(of: "old", with: String(item))
                    let expn = NSExpression(format: op)
                    let val = expn.expressionValue(with: nil, context: nil)
                    
                    let worry = Int("\(val!)")! % cm
                    
                    if worry % monkey.divisibleBy == 0 {
                        monkeys[monkey.trueMonkey].items.append(worry)
                    } else {
                        monkeys[monkey.falseMonkey].items.append(worry)
                    }
                    
                    counts[i] = counts[i]! + 1
                }
                
                monkey.items = []
            }
        }
        
        var max0 = -1
        for v in counts.values {
            if v > max0 {
                max0 = v
            }
        }
        
        var max1 = -1
        for v in counts.values {
            if v > max1 && v < max0 {
                max1 = v
            }
        }
        
        print(max0 * max1)
    }
    
}
