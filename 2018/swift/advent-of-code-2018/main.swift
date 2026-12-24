//
//  main.swift
//  advent-of-code-2018
//
//  Created by Ken Giroux on 12/5/20.
//

import Foundation

let vm = VirtualMachine()
vm.r[0] = 2
vm.run(input_day21)

print("\(vm.r)")
