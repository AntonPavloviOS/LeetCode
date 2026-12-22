class Solution {
    func mySqrt(_ x: Int) -> Int {
        guard x > 1 else { return x }

        var left = 1
        var right = x / 2

        while left <= right {
            let mid = left + (right - left) / 2

            if mid <= x / mid {
                left = mid + 1
            } else {
                right = mid - 1
            }
        }

        return right
    }
}
