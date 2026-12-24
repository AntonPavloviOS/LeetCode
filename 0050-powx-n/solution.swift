class Solution {
    func myPow(_ x: Double, _ n: Int) -> Double {
        var base = x
        var power = abs(n)
        var result = 1.0

        while power > 0 {
            if power % 2 == 1 {
                result *= base
            }

            base *= base
            power /= 2
        }

        return n < 0 ? 1 / result : result
    }
}
