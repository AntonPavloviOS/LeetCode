
class LFUCache {

    private final class Node {
        let key: Int
        var value: Int
        var frequency = 1

        weak var prev: Node?
        var next: Node?

        init(_ key: Int, _ value: Int) {
            self.key = key
            self.value = value
        }
    }

    private final class LinkedList {
        private let head = Node(0, 0)
        private let tail = Node(0, 0)

        var isEmpty: Bool {
            head.next === tail
        }

        init() {
            head.next = tail
            tail.prev = head
        }

        func addFirst(_ node: Node) {
            node.prev = head
            node.next = head.next
            head.next?.prev = node
            head.next = node
        }

        func remove(_ node: Node) {
            node.prev?.next = node.next
            node.next?.prev = node.prev
            node.prev = nil
            node.next = nil
        }

        func removeLast() -> Node? {
            guard !isEmpty, let last = tail.prev else {
                return nil
            }

            remove(last)
            return last
        }
    }

    private let capacity: Int
    private var minFrequency = 0
    private var cache: [Int: Node] = [:]
    private var frequencies: [Int: LinkedList] = [:]

    init(_ capacity: Int) {
        self.capacity = capacity
    }

    func get(_ key: Int) -> Int {
        guard let node = cache[key] else {
            return -1
        }

        updateFrequency(node)
        return node.value
    }

    func put(_ key: Int, _ value: Int) {
        guard capacity > 0 else { return }

        if let node = cache[key] {
            node.value = value
            updateFrequency(node)
            return
        }

        if cache.count == capacity {
            if let list = frequencies[minFrequency],
               let removed = list.removeLast() {
                cache.removeValue(forKey: removed.key)

                if list.isEmpty {
                    frequencies.removeValue(forKey: minFrequency)
                }
            }
        }

        let node = Node(key, value)
        cache[key] = node
        minFrequency = 1

        getList(1).addFirst(node)
    }

    private func updateFrequency(_ node: Node) {
        let frequency = node.frequency

        if let list = frequencies[frequency] {
            list.remove(node)

            if list.isEmpty {
                frequencies.removeValue(forKey: frequency)

                if minFrequency == frequency {
                    minFrequency += 1
                }
            }
        }

        node.frequency += 1
        getList(node.frequency).addFirst(node)
    }

    private func getList(_ frequency: Int) -> LinkedList {
        if let list = frequencies[frequency] {
            return list
        }

        let list = LinkedList()
        frequencies[frequency] = list
        return list
    }
}
