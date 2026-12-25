class Solution {
    func findMedianSortedArrays(_ a: [Int], _ b: [Int]) -> Double {
        if a.count > b.count {
            return findMedianSortedArrays(b, a)
        }

        let m = a.count, n = b.count
        var l = 0, r = m

        while l <= r {
            let i = (l + r) / 2
            let j = (m + n + 1) / 2 - i

            let x = i == 0 ? Int.min : a[i - 1]
            let y = j == 0 ? Int.min : b[j - 1]
            let u = i == m ? Int.max : a[i]
            let v = j == n ? Int.max : b[j]

            if x > v {
                r = i - 1
            } else if y > u {
                l = i + 1
            } else {
                let mid = Double(max(x, y))

                return (m + n) % 2 == 1
                    ? mid
                    : (mid + Double(min(u, v))) / 2
            }
        }

        return 0
    }
}
