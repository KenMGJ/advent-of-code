//
//  day13.swift
//  hello
//
//  Created by Ken Giroux on 11/27/20.
//

import Darwin
import Foundation

func clear() {
	let p = Process()
	p.launchPath = "/usr/bin/clear"
	p.launch()
}

enum Tile: Int {
	case empty = 0
	case wall
	case block
	case paddle
	case ball
}

class Day13 {

	var screen = Dictionary<Point, Tile>()
	var maxX = 0
	var maxY = 0
	
	var ball = Point(x: -1, y: -1)
	var paddle = Point(x: -1, y: -1)
	
	var score = 0
	
	func run() {
		
		let input = readInput("day13")
		
		var inputLines = IntcodeInput()
		// inputLines.lines.append("1")
		
		var outputLines = IntcodeOutput()
		
		var machine = IntcodeMachine(input: input, inputLines: inputLines, outputLines: outputLines)
		machine.run()

		let out = outputLines.lines
		processOutput(out: out)
		
		var cnt = 0
		for p in screen.enumerated() {
			if p.element.value == .block {
				cnt += 1
			}
		}
		
		print("Part 1: \(cnt)")
		print()
		
		// Part 2
		inputLines = IntcodeInput()
		outputLines = IntcodeOutput()
	
		machine = IntcodeMachine(input: input, inputLines: inputLines, outputLines: outputLines)
		machine.memory[0] = 2
		
		while !machine.HALT {
			
			outputLines.lines.removeAll()
			
			machine.run()
			
			let out = outputLines.lines
			processOutput(out: out)
			
			drawScreen()
			
			if machine.HALT {
				break
			}
			
			if ball.x < paddle.x {
				inputLines.lines.append("-1")
			} else if ball.x > paddle.x {
				inputLines.lines.append("1")
			} else {
				inputLines.lines.append("0")
			}
			
			do {
				usleep(10000)
			}
			/*
			print("? ", terminator: " ")
			let line = readLine()
			
			if line == "a" {
				inputLines.lines.append("-1")
			} else if line == "d" {
				inputLines.lines.append("1")
			} else {
				inputLines.lines.append("0")
			}
			*/
		}
	}
	
	func drawScreen() {

		print("\u{001B}[2J")
		print("SCORE: \(score)")
		for y in 0...maxY {
			for x in 0...maxX {
					
				var chr = " "
				
				switch screen[Point(x: x, y: y)] {
				case .empty:
					chr = " "
				case .wall:
					chr = "+"
				case .block:
					chr = "."
				case .paddle:
					chr = "="
				case .ball:
					chr = "@"
				case .none:
					chr = " "
				}
				print(chr, terminator: "")
			}
			print()
		}
	}
	
	func processOutput(out: [String]) {

		var i = 0
		while i < out.count {
			
			let xStr = out[i]
			i += 1
			let yStr = out[i]
			i += 1
			let tileStr = out[i]
			i += 1
			
			if let x = Int(xStr), let y = Int(yStr), let tile = Int(tileStr) {
				if x > maxX {
					maxX = x
				}
				if y > maxY {
					maxY = y
				}
				
				if x == -1 && y == 0 {
					score = tile
				} else {
					let p = Point(x: x, y: y)
					let t = Tile(rawValue: tile)
					
					if t == .ball {
						ball = p
					} else if t == .paddle {
						paddle = p
					}
					
					screen[p] = t
				}
			}
		}
	}
}
