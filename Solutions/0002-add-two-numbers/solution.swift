/**
 * Definition for singly-linked list.
 * public class ListNode {
 *     public var val: Int
 *     public var next: ListNode?
 *     public init() { self.val = 0; self.next = nil; }
 *     public init(_ val: Int) { self.val = val; self.next = nil; }
 *     public init(_ val: Int, _ next: ListNode?) { self.val = val; self.next = next; }
 * }
 */
class Solution {
    func addTwoNumbers(_ l1: ListNode?, _ l2: ListNode?) -> ListNode? {
        guard var current = l1 else { return l2 }

        var other = l2
        var carry = 0

        while true {
            let sum = current.val + (other?.val ?? 0) + carry
            carry = sum >= 10 ? 1 : 0
            current.val = sum - carry * 10

            other = other?.next

            if current.next == nil {
                current.next = other
                other = nil
            }

            if other == nil && carry == 0 { break }

            guard let next = current.next else {
                current.next = ListNode(1)
                break
            }

            current = next
        }

        return l1
    }
}
