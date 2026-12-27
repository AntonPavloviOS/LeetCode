class Solution {
    func containsNearbyAlmostDuplicate(
        _ nums: [Int],
        _ indexDiff: Int,
        _ valueDiff: Int
    ) -> Bool {
        let width = valueDiff + 1
        var buckets = [Int: Int]()

        func bucketID(_ x: Int) -> Int {
            x >= 0 ? x / width : (x + 1) / width - 1
        }

        for i in nums.indices {
            let x = nums[i]
            let id = bucketID(x)

            if buckets[id] != nil {
                return true
            }

            if let left = buckets[id - 1], x - left <= valueDiff {
                return true
            }

            if let right = buckets[id + 1], right - x <= valueDiff {
                return true
            }

            buckets[id] = x

            if i >= indexDiff {
                buckets.removeValue(
                    forKey: bucketID(nums[i - indexDiff])
                )
            }
        }

        return false
    }
}
