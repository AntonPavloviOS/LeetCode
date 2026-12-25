class MyQueue {
    private var input = [Int]()
    private var output = [Int]()

    init() {}

    func push(_ x: Int) {
        input.append(x)
    }

    func pop() -> Int {
        transfer()
        return output.removeLast()
    }

    func peek() -> Int {
        transfer()
        return output.last!
    }

    func empty() -> Bool {
        input.isEmpty && output.isEmpty
    }

    private func transfer() {
        if output.isEmpty {
            while let value = input.popLast() {
                output.append(value)
            }
        }
    }
}
