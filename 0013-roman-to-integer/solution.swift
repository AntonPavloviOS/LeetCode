class Solution {
    func romanToInt(_ s: String) -> Int {
        var result = 0
        var previous = 0

        for byte in s.utf8 {
            let value: Int

            switch byte {
            case 73: value = 1
            case 86: value = 5
            case 88: value = 10
            case 76: value = 50
            case 67: value = 100
            case 68: value = 500
            default: value = 1000
            }

            result += value > previous ? value - 2 * previous : value
            previous = value
        }

        return result
    }
}
