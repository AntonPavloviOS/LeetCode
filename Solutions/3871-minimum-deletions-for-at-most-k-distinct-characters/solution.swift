class Solution {
    func minDeletion(_ s: String, _ k: Int) -> Int {
        var frequency = [Character: Int]()

        for char in s {
            frequency[char, default: 0] += 1
        }

        let counts = frequency.values.sorted()
        let excess = max(0, counts.count - k)

        return counts.prefix(excess).reduce(0, +)
    }
}
