class Solution {
    func calculateMinimumHP(_ dungeon: [[Int]]) -> Int {
        let n = dungeon[0].count
        var dp = Array(repeating: Int.max, count: n + 1)
        dp[n - 1] = 1

        for row in dungeon.reversed() {
            for j in (0..<n).reversed() {
                dp[j] = max(1, min(dp[j], dp[j + 1]) - row[j])
            }
        }

        return dp[0]
    }
}
