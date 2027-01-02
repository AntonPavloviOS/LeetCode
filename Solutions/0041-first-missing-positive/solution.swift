class Solution {
    func firstMissingPositive(_ nums: [Int]) -> Int {
        var nums = nums
        let n = nums.count

        for i in 0..<n {
            while nums[i] > 0 && nums[i] <= n {
                let correctIndex = nums[i] - 1

                if nums[i] == nums[correctIndex] {
                    break
                }

                nums.swapAt(i, correctIndex)
            }
        }

        for i in 0..<n {
            if nums[i] != i + 1 {
                return i + 1
            }
        }

        return n + 1
    }
}
