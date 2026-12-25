class Solution {
    func titleToNumber(_ columnTitle: String) -> Int {
        var result = 0

        for char in columnTitle.utf8 {
            result = result * 26 + Int(char) - 64
        }

        return result
    }
}
