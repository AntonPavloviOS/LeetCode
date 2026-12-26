final class MinStack {
    private var stack = [Int]()
    private var minimum = 0

    func push(_ value: Int) {
        if stack.isEmpty {
            minimum = value
        }

        if value < minimum {
            stack.append(2 * value - minimum)
            minimum = value
        } else {
            stack.append(value)
        }
    }

    func pop() {
        let value = stack.removeLast()

        if value < minimum {
            minimum = 2 * minimum - value
        }
    }

    func top() -> Int {
        let value = stack.last!
        return value < minimum ? minimum : value
    }

    func getMin() -> Int {
        minimum
    }
}
