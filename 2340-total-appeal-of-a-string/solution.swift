class Solution {
    func appealSum(_ s: String) -> Int {
        var last = [Int](repeating: -1, count: 26)
        var current = 0
        var total = 0

        for (i, char) in s.utf8.enumerated() {
            let index = Int(char) - 97
            current += i - last[index]
            last[index] = i
            total += current
        }

        return total
    }
}
