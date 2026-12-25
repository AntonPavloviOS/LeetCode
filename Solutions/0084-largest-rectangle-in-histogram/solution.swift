class Solution {
    func largestRectangleArea(_ heights: [Int]) -> Int {
        let n = heights.count
        var stack = [Int]()
        stack.reserveCapacity(n)

        var maxArea = 0

        for i in 0..<n {
            while let last = stack.last, heights[last] >= heights[i] {
                stack.removeLast()

                let width = i - (stack.last ?? -1) - 1
                maxArea = max(maxArea, heights[last] * width)
            }

            stack.append(i)
        }

        while let last = stack.popLast() {
            let width = n - (stack.last ?? -1) - 1
            maxArea = max(maxArea, heights[last] * width)
        }

        return maxArea
    }
}
