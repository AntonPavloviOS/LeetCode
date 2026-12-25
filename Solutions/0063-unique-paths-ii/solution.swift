class Solution {
    func uniquePathsWithObstacles(_ obstacleGrid: [[Int]]) -> Int {
        let n = obstacleGrid[0].count
        var dp = Array(repeating: 0, count: n)
        dp[0] = 1

        for row in obstacleGrid {
            for j in 0..<n {
                if row[j] == 1 {
                    dp[j] = 0
                } else if j > 0 {
                    dp[j] += dp[j - 1]
                }
            }
        }

        return dp[n - 1]
    }
}
