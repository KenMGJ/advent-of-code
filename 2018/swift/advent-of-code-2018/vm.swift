//
//  vm.swift
//  advent-of-code-2018
//
//  Created by Ken Giroux on 12/5/20.
//

import Foundation

enum Operation: String {
    case eqri = "eqri"
    case bori = "bori"
    case addi = "addi"
    case bani = "bani"
    case seti = "seti"
    case eqrr = "eqrr"
    case addr = "addr"
    case gtri = "gtri"
    case borr = "borr"
    case gtir = "gtir"
    case setr = "setr"
    case eqir = "eqir"
    case mulr = "mulr"
    case muli = "muli"
    case gtrr = "gtrr"
    case banr = "banr"
}

struct Instruction {
    let op: Operation
    let a: Int
    let b: Int
    let c: Int
}

class VirtualMachine {

    var r = [0,0,0,0,0,0]
    var mem = [Instruction]()
    
    var ptr = 0
    var pReg = 0
    
    func run(_ input: String) {
        input.enumerateLines{ line, _ in
            
            let parts = Array(line.split(separator: " "))
            if parts[0] == "#ip" {
                if let p = Int(parts[1]) {
                    self.pReg = p
                }
            } else {
                if let op = Operation(rawValue: String(parts[0])), let a = Int(parts[1]), let b = Int(parts[2]), let c = Int(parts[3]) {
                    self.mem.append(Instruction(op: op, a: a, b: b, c: c))
                }
            }
        }
        
        while ptr < mem.count {

            r[pReg] = ptr

            let inst = mem[ptr]

            let op = inst.op
            let a = inst.a
            let b = inst.b
            let c = inst.c

            switch op {
            case .eqri:
                r[c] = r[a] == b ? 1 : 0
            case .bori:
                r[c] = r[a] | b
            case .addi:
                r[c] = r[a] + b
            case .bani:
                r[c] = r[a] & b
            case .seti:
                r[c] = a
            case .eqrr:
                r[c] = r[a] == r[b] ? 1 : 0
            case .addr:
                r[c] = r[a] + r[b]
            case .gtri:
                r[c] = r[a] > b ? 1 : 0
            case .borr:
                r[c] = r[a] | r[b]
            case .gtir:
                r[c] = a > r[b] ? 1 : 0
            case .setr:
                r[c] = r[a]
            case .eqir:
                r[c] = a == r[b] ? 1 : 0
            case .mulr:
                r[c] = r[a] * r[b]
            case .muli:
                r[c] = r[a] * b
            case .gtrr:
                r[c] = r[a] > r[b] ? 1 : 0
            case .banr:
                r[c] = r[a] & r[b]
            }
            
            ptr = r[pReg]
            ptr += 1
        }
    }


}
