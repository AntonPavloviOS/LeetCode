class Solution {
    func myAtoi(_ s: String) -> Int {
        let chars = Array(s.utf8)
        var i = 0
        var sign = 1
        var result = 0

        while i < chars.count && chars[i] == 32 {
            i += 1
        }

        if i < chars.count && (chars[i] == 43 || chars[i] == 45) {
            sign = chars[i] == 45 ? -1 : 1
            i += 1
        }

        while i < chars.count && chars[i] >= 48 && chars[i] <= 57 {
            result = result * 10 + Int(chars[i] - 48)
            let signed = result * sign

            if signed > Int32.max { return Int(Int32.max) }
            if signed < Int32.min { return Int(Int32.min) }

            i += 1
        }

        return result * sign
    }
}
