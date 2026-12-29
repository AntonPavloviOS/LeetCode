class Solution {
    func maxProfit(_ n: Int, _ edges: [[Int]], _ score: [Int]) -> Int {
        var prerequisites = [Int](repeating: 0, count: n)

        for edge in edges {
            prerequisites[edge[1]] |= 1 << edge[0]
        }

        let fullMask = (1 << n) - 1
        var dp = [Int](repeating: -1, count: 1 << n)
        dp[0] = 0

        for mask in 0..<fullMask {
            guard dp[mask] != -1 else { continue }

            let position = mask.nonzeroBitCount + 1
            var remaining = fullMask ^ mask

            while remaining != 0 {
                let node = remaining.trailingZeroBitCount
                let bit = 1 << node

                remaining &= remaining - 1

                guard mask & prerequisites[node] == prerequisites[node]
                else { continue }

                let nextMask = mask | bit
                let profit = dp[mask] + score[node] * position

                dp[nextMask] = max(dp[nextMask], profit)
            }
        }

        return dp[fullMask]
    }
}
