class Solution {
    private final class TrieNode {
        var children: [Character: TrieNode] = [:]
        var word: String?
    }

    func findWords(_ board: [[Character]], _ words: [String]) -> [String] {
        let root = TrieNode()
        let rows = board.count
        let cols = board[0].count
        var board = board
        var result = [String]()

        for word in words {
            var node = root

            for char in word {
                if node.children[char] == nil {
                    node.children[char] = TrieNode()
                }
                node = node.children[char]!
            }

            node.word = word
        }

        func dfs(_ r: Int, _ c: Int, _ parent: TrieNode) {
            let char = board[r][c]

            guard let node = parent.children[char] else { return }

            if let word = node.word {
                result.append(word)
                node.word = nil
            }

            board[r][c] = "#"

            if r > 0 { dfs(r - 1, c, node) }
            if c > 0 { dfs(r, c - 1, node) }
            if r + 1 < rows { dfs(r + 1, c, node) }
            if c + 1 < cols { dfs(r, c + 1, node) }

            board[r][c] = char

            if node.children.isEmpty {
                parent.children[char] = nil
            }
        }

        for r in 0..<rows {
            for c in 0..<cols {
                if root.children.isEmpty { return result }
                dfs(r, c, root)
            }
        }

        return result
    }
}
