class Solution {
    func minLights(_ lights: [Int]) -> Int {
        let n = lights.count
        var diff = [Int](repeating: 0, count: n + 1)

        for i in 0..<n where lights[i] > 0 {
            let left = max(0, i - lights[i])
            let right = min(n - 1, i + lights[i])

            diff[left] += 1
            diff[right + 1] -= 1
        }

        var coverage = 0
        var coveredUntil = -1
        var result = 0

        for i in 0..<n {
            coverage += diff[i]

            if coverage == 0 && i > coveredUntil {
                result += 1
                coveredUntil = i + 2
            }
        }

        return result
    }
}
