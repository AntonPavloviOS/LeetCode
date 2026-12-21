class Solution {
    func longestCommonPrefix(_ strs: [String]) -> String {
        let first = strs[0]
        var length = first.utf8.count

        for str in strs.dropFirst() {
            var count = 0

            for (a, b) in zip(first.utf8.prefix(length), str.utf8) {
                if a != b { break }
                count += 1
            }

            if count == 0 { return "" }
            length = count
        }

        return String(decoding: first.utf8.prefix(length), as: UTF8.self)
    }
}
