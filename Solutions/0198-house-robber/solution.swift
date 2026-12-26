class Solution {
    func rob(_ nums: [Int]) -> Int {
        var previous = 0
        var current = 0

        for money in nums {
            let next = max(current, previous + money)
            previous = current
            current = next
        }

        return current
    }
}
