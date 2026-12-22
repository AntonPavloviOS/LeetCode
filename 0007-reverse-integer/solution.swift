class Solution {
    func reverse(_ x: Int) -> Int {
        guard var x = Int32(exactly: x) else { return 0 }
        var result: Int32 = 0

        while x != 0 {
            let digit = x % 10
            x /= 10

            let (product, mulOverflow) =
                result.multipliedReportingOverflow(by: 10)
            if mulOverflow { return 0 }

            let (sum, addOverflow) =
                product.addingReportingOverflow(digit)
            if addOverflow { return 0 }

            result = sum
        }

        return Int(result)
    }
}
