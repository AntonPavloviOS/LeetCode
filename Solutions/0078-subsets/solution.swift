class Solution {
    func subsets(_ nums: [Int]) -> [[Int]] {
        var result: [[Int]] = [[]]
        result.reserveCapacity(1 << nums.count)

        for num in nums {
            let count = result.count

            for i in 0..<count {
                result.append(result[i] + [num])
            }
        }

        return result
    }
}
