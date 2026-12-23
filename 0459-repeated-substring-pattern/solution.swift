class Solution {
    func repeatedSubstringPattern(_ s: String) -> Bool {
        let bytes = Array(s.utf8)
        let n = bytes.count

        guard n > 1 else { return false }

        var prefix = [Int](repeating: 0, count: n)
        var j = 0

        for i in 1..<n {
            while j > 0 && bytes[i] != bytes[j] {
                j = prefix[j - 1]
            }

            if bytes[i] == bytes[j] {
                j += 1
            }

            prefix[i] = j
        }

        let period = n - prefix[n - 1]

        return period < n && n % period == 0
    }
}
