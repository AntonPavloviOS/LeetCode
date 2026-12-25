class Solution {
    func threeSum(_ nums: [Int]) -> [[Int]] {
        let nums = nums.sorted()
        let n = nums.count
        var result = [[Int]]()

        for i in 0..<(n - 2) {
            let a = nums[i]

            if a + nums[i + 1] + nums[i + 2] > 0 { break }
            if i > 0 && a == nums[i - 1] { continue }
            if a + nums[n - 2] + nums[n - 1] < 0 { continue }

            var left = i + 1
            var right = n - 1
            let target = -a

            while left < right {
                let b = nums[left]
                let c = nums[right]
                let sum = b + c

                if sum == target {
                    result.append([a, b, c])
                }

                if sum <= target {
                    repeat { left += 1 }
                    while left < right && nums[left] == b
                }

                if sum >= target {
                    repeat { right -= 1 }
                    while left < right && nums[right] == c
                }
            }
        }

        return result
    }
}
