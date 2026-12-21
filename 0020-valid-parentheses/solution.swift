class Solution {
    func isValid(_ s: String) -> Bool {
        let n = s.utf8.count
        guard n % 2 == 0 else { return false }

        var stack = [UInt8]()
        stack.reserveCapacity(n / 2)

        for byte in s.utf8 {
            switch byte {
            case 40: stack.append(41)
            case 91: stack.append(93)
            case 123: stack.append(125)
            default:
                if stack.popLast() != byte { return false }
            }
        }

        return stack.isEmpty
    }
}
