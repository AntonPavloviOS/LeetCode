class Solution {
    func preorderTraversal(_ root: TreeNode?) -> [Int] {
        var result = [Int]()

        func dfs(_ node: TreeNode?) {
            guard let node = node else { return }

            result.append(node.val)
            dfs(node.left)
            dfs(node.right)
        }

        dfs(root)
        return result
    }
}
