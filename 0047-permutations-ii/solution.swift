class Solution {
    func permuteUnique(_ nums: [Int]) -> [[Int]] {
        let nums = nums.sorted()
        var result = [[Int]]()
        var path = [Int]()
        var used = Array(repeating: false, count: nums.count)

        func backtrack() {
            if path.count == nums.count {
                result.append(path)
                return
            }

            for i in nums.indices {
                if used[i] {
                    continue
                }

                if i > 0 && nums[i] == nums[i - 1] && !used[i - 1] {
                    continue
                }

                used[i] = true
                path.append(nums[i])

                backtrack()

                path.removeLast()
                used[i] = false
            }
        }

        backtrack()
        return result
    }
}
