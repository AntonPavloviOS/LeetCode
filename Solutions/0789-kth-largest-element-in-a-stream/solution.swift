class KthLargest {
    private let k: Int
    private var heap: [Int] = []

    init(_ k: Int, _ nums: [Int]) {
        self.k = k

        for num in nums {
            _ = add(num)
        }
    }

    func add(_ val: Int) -> Int {
        if heap.count < k {
            heap.append(val)
            siftUp(heap.count - 1)
        } else if val > heap[0] {
            heap[0] = val
            siftDown(0)
        }

        return heap[0]
    }

    private func siftUp(_ index: Int) {
        var child = index

        while child > 0 {
            let parent = (child - 1) / 2

            guard heap[child] < heap[parent] else {
                break
            }

            heap.swapAt(child, parent)
            child = parent
        }
    }

    private func siftDown(_ index: Int) {
        var parent = index

        while true {
            let left = parent * 2 + 1
            let right = left + 1
            var smallest = parent

            if left < heap.count,
               heap[left] < heap[smallest] {
                smallest = left
            }

            if right < heap.count,
               heap[right] < heap[smallest] {
                smallest = right
            }

            guard smallest != parent else {
                break
            }

            heap.swapAt(parent, smallest)
            parent = smallest
        }
    }
}
