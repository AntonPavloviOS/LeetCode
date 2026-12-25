class Solution {
    func climbStairs(_ n: Int) -> Int {
        var previous = 1
        var current = 1

        for _ in 1..<n {
            (previous, current) = (current, previous + current)
        }

        return current
    }
}
