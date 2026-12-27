class MedianFinder {
    private var lower = Heap(sort: >)
    private var upper = Heap(sort: <)

    init() {}

    func addNum(_ num: Int) {
        lower.push(num)
        upper.push(lower.pop())

        if upper.count > lower.count {
            lower.push(upper.pop())
        }
    }

    func findMedian() -> Double {
        if lower.count > upper.count {
            return Double(lower.top)
        }

        return (Double(lower.top) + Double(upper.top)) / 2
    }
}

private struct Heap {
    private var data: [Int] = []
    let sort: (Int, Int) -> Bool

    var count: Int { data.count }
    var top: Int { data[0] }

    mutating func push(_ value: Int) {
        data.append(value)
        var i = data.count - 1

        while i > 0 {
            let p = (i - 1) / 2

            guard sort(data[i], data[p]) else { break }

            data.swapAt(i, p)
            i = p
        }
    }

    mutating func pop() -> Int {
        data.swapAt(0, data.count - 1)
        let result = data.removeLast()
        var i = 0

        while true {
            let left = i * 2 + 1
            let right = left + 1
            var best = i

            if left < count && sort(data[left], data[best]) {
                best = left
            }

            if right < count && sort(data[right], data[best]) {
                best = right
            }

            if best == i { break }

            data.swapAt(i, best)
            i = best
        }

        return result
    }
}
