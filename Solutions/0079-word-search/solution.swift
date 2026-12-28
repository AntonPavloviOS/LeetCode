class Solution {
    func exist(_ board: [[Character]], _ word: String) -> Bool {
        var board = board
        let word = Array(word)
        let rows = board.count
        let cols = board[0].count

        func dfs(_ row: Int, _ col: Int, _ index: Int) -> Bool {
            guard row >= 0, row < rows,
                  col >= 0, col < cols,
                  board[row][col] == word[index]
            else {
                return false
            }

            if index == word.count - 1 {
                return true
            }

            let character = board[row][col]
            board[row][col] = "#"

            let found =
                dfs(row + 1, col, index + 1) ||
                dfs(row - 1, col, index + 1) ||
                dfs(row, col + 1, index + 1) ||
                dfs(row, col - 1, index + 1)

            board[row][col] = character

            return found
        }

        for row in 0..<rows {
            for col in 0..<cols {
                if dfs(row, col, 0) {
                    return true
                }
            }
        }

        return false
    }
}
