//
//  day07.swift
//  advent-of-code-2022
//
//  Created by Ken Giroux on 12/5/22.
//

import Foundation

class Day07: Challenge {
    
    class DirInfo {
        var directories: Dictionary<String, DirInfo> = [:]
        var files: Dictionary<String, Int> = [:]
        
        var calculatedSize: Int?
        
        func size() -> Int {
            if calculatedSize == nil {
                calculatedSize = directories.reduce(0, { x,y in x + y.value.size() }) + files.reduce(0, { x,y in x + y.value })
            }
            return calculatedSize!
        }
    }
    
    let root = DirInfo()
    var dirs: [DirInfo] = []
    var totalSize = 0
    
    func part1() {
        let lines = inputToStringArray(input_day07)
        
        var current = root
        var stack: [DirInfo] = []
        dirs.append(root)
        
        for line in lines {
            
            if line.hasPrefix("$ cd") {

                let pattern = #"d (.+)$"#
                let parts = parseFromRegex(pattern: pattern, input: line, parts: 1)
                
                let dir = parts[0]
                if dir == ".." {
                    current = stack.removeLast()
                } else if dir == "/" {
                    current = root
                } else {
                    stack.append(current)
                    current = current.directories[dir]!
                }
                
            } else if line.hasPrefix("$ ls") {
                // skip
            } else if line.hasPrefix("dir") {
                
                let pattern = #"dir (.+)$"#
                let parts = parseFromRegex(pattern: pattern, input: line, parts: 1)
                let dirName = parts[0]
                
                let newDir = DirInfo()
                current.directories[dirName] = newDir
                dirs.append(newDir)
                
            } else {
                
                let pattern = #"^(\d+) (.+)$"#
                let parts = parseFromRegex(pattern: pattern, input: line, parts: 2)
             
                current.files[parts[1]] = Int(parts[0])
            }
        }
        
        for d in dirs {
            let size = d.size()
            if size <= 100000 {
                totalSize += size
            }
        }
        print(totalSize)
    }
    
    func part2() {
        
        var min = root.size()
        for d in dirs {
            let size = d.size()
            if 70000000 - root.size() + size >= 30000000 {
                if size < min {
                    min = size
                }
            }
        }
        print(min)
    }

}
