class Solution {
    func lengthOfLastWord(_ s: String) -> Int {
        var length = 0

        for char in s.reversed() {
            if char == " " {
                if length > 0 { break }
            } else {
                length += 1
            }
        }

        return length
    }
}
