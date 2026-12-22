class Solution {
    func removeElements(_ head: ListNode?, _ val: Int) -> ListNode? {
        let dummy = ListNode(0)
        dummy.next = head
        var current = dummy

        while let next = current.next {
            if next.val == val {
                current.next = next.next
            } else {
                current = next
            }
        }

        return dummy.next
    }
}
