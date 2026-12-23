class Solution {
    func nextGreaterElement(_ nums1: [Int], _ nums2: [Int]) -> [Int] {
        var stack = [Int]()
        var nextGreater = [Int: Int]()

        for num in nums2 {
            while let last = stack.last, last < num {
                nextGreater[stack.removeLast()] = num
            }

            stack.append(num)
        }

        return nums1.map { nextGreater[$0] ?? -1 }
    }
}
