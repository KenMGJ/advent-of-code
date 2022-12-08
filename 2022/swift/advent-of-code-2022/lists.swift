//
//  lists.swift
//  advent-of-code-2022
//
//  Created by Ken Giroux on 12/7/22.
//

import Foundation

class Node<T> {
    var value: T
    var next: Node<T>?
    weak var previous: Node<T>?
    
    init(_ value: T) {
        self.value = value
    }
}

extension Node: CustomStringConvertible {
    public var description: String {
        return "\(value)"
    }
}

class LinkedList<T> {
    fileprivate var head: Node<T>?
    private var tail: Node<T>?

    public var isEmpty: Bool {
      return head == nil
    }

    public var first: Node<T>? {
      return head
    }

    public var last: Node<T>? {
      return tail
    }
    
    public func append(_ value: T) {
        let newNode = Node(value)

        if let tailNode = tail {
          newNode.previous = tailNode
          tailNode.next = newNode
        } else {
          head = newNode
        }
        tail = newNode
    }
    
    public func nodeAt(_ index: Int) -> Node<T>? {
      if index >= 0 {
        var node = head
        var i = index

        while node != nil {
          if i == 0 { return node }
          i -= 1
          node = node!.next
        }
      }

      return nil
    }
    
    public func removeAll() {
      head = nil
      tail = nil
    }
    
    public func remove(_ node: Node<T>) -> T {
      let prev = node.previous
      let next = node.next

      if let prev = prev {
        prev.next = next
      } else {
        head = next
      }
      next?.previous = prev

      if next == nil {
        tail = prev
      }

      node.previous = nil
      node.next = nil

      return node.value
    }
    
}

extension LinkedList: CustomStringConvertible {

  public var description: String {
    var text = "["
    var node = head

    while node != nil {
      text += "\(node!.value)"
      node = node!.next
      if node != nil { text += ", " }
    }

    return text + "]"
  }
}
