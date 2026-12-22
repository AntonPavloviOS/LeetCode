class Solution {
    func isMatch(_ s: String, _ p: String) -> Bool {
        let text = Array(s)
        let pattern = Array(p)
        let m = text.count
        let n = pattern.count

        var dp = Array(
            repeating: Array(repeating: false, count: n + 1),
            count: m + 1
        )

        dp[0][0] = true

        for j in 1...n {
            if pattern[j - 1] == "*" && j >= 2 {
                dp[0][j] = dp[0][j - 2]
            }
        }

        for i in 1...m {
            for j in 1...n {
                if pattern[j - 1] == "*" {
                    dp[i][j] = dp[i][j - 2]

                    if pattern[j - 2] == "." ||
                        pattern[j - 2] == text[i - 1] {
                        dp[i][j] = dp[i][j] || dp[i - 1][j]
                    }
                } else if pattern[j - 1] == "." ||
                            pattern[j - 1] == text[i - 1] {
                    dp[i][j] = dp[i - 1][j - 1]
                }
            }
        }

        return dp[m][n]
    }
}
