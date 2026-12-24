class Solution {
    func rotateRight(_ head: ListNode?, _ k: Int) -> ListNode? {
        guard let head, head.next != nil, k != 0 else {
            return head
        }

        var tail = head
        var length = 1

        while let next = tail.next {
            tail = next
            length += 1
        }

        let shift = k % length
        guard shift != 0 else { return head }

        var newTail = head

        for _ in 1..<(length - shift) {
            if let next = newTail.next {
                newTail = next
            }
        }

        let newHead = newTail.next
        newTail.next = nil
        tail.next = head

        return newHead
    }
}
