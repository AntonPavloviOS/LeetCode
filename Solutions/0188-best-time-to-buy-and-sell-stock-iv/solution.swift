class Solution {
    func maxProfit(_ k: Int, _ prices: [Int]) -> Int {
        let n = prices.count
        guard n > 1, k > 0 else { return 0 }

        if k >= n / 2 {
            var profit = 0

            for i in 1..<n {
                profit += max(0, prices[i] - prices[i - 1])
            }

            return profit
        }

        var buy = [Int](repeating: -prices[0], count: k + 1)
        var sell = [Int](repeating: 0, count: k + 1)

        for price in prices.dropFirst() {
            for i in 1...k {
                buy[i] = max(buy[i], sell[i - 1] - price)
                sell[i] = max(sell[i], buy[i] + price)
            }
        }

        return sell[k]
    }
}
