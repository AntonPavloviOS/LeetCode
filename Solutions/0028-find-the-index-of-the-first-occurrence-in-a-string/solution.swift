class Solution {
    func strStr(_ haystack: String, _ needle: String) -> Int {
        let text = Array(haystack.utf8)
        let pattern = Array(needle.utf8)

        guard text.count >= pattern.count else { return -1 }
        guard !pattern.isEmpty else { return 0 }

        for i in 0...(text.count - pattern.count) {
            var j = 0

            while j < pattern.count && text[i + j] == pattern[j] {
                j += 1
            }

            if j == pattern.count {
                return i
            }
        }

        return -1
    }
}
