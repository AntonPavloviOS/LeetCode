class Solution {
    func solveNQueens(_ n: Int) -> [[String]] {
        let mask = (1 << n) - 1
        var result = [[String]]()
        var board = [String]()

        let rows = (0..<n).map { col in
            String(repeating: ".", count: col) +
            "Q" +
            String(repeating: ".", count: n - col - 1)
        }

        func backtrack(_ cols: Int, _ left: Int, _ right: Int) {
            if cols == mask {
                result.append(board)
                return
            }

            var available = mask & ~(cols | left | right)

            while available != 0 {
                let bit = available & -available
                available ^= bit

                board.append(rows[bit.trailingZeroBitCount])

                backtrack(
                    cols | bit,
                    ((left | bit) << 1) & mask,
                    (right | bit) >> 1
                )

                board.removeLast()
            }
        }

        backtrack(0, 0, 0)
        return result
    }
}
