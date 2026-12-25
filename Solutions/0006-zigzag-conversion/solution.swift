class Solution {
    func convert(_ s: String, _ numRows: Int) -> String {
        guard numRows > 1, numRows < s.count else {
            return s
        }

        var rows = Array(repeating: "", count: numRows)
        var currentRow = 0
        var direction = 1

        for char in s {
            rows[currentRow].append(char)

            if currentRow == 0 {
                direction = 1
            } else if currentRow == numRows - 1 {
                direction = -1
            }

            currentRow += direction
        }

        return rows.joined()
    }
}
