class Solution {
    func isSymmetric(_ root: TreeNode?) -> Bool {
        func isMirror(_ a: TreeNode?, _ b: TreeNode?) -> Bool {
            guard let a = a, let b = b else {
                return a == nil && b == nil
            }

            return a.val == b.val
                && isMirror(a.left, b.right)
                && isMirror(a.right, b.left)
        }

        return isMirror(root?.left, root?.right)
    }
}
