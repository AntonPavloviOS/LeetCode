class Solution {
    func longestPalindrome(_ s: String) -> String {
        let bytes = Array(s.utf8)
        let n = bytes.count
        guard n > 1 else { return s }

        var radius = [UInt16](repeating: 0, count: 2 * n)
        var center = 0
        var right = 0
        var bestStart = 0
        var bestLength = 1

        for i in 1..<(2 * n) {
            if 2 * n - i <= bestLength { break }

            var length = i & 1

            if i < right {
                length = min(Int(radius[2 * center - i]), right - i)
            }

            while i > length && i + length < 2 * n &&
                  bytes[(i - length) / 2 - 1] == bytes[(i + length) / 2] {
                length += 2
            }

            radius[i] = UInt16(length)

            if i + length > right {
                center = i
                right = i + length
            }

            if length > bestLength {
                bestLength = length
                bestStart = (i - length) / 2
            }
        }

        return String(
            decoding: bytes[bestStart..<(bestStart + bestLength)],
            as: UTF8.self
        )
    }
}
