class Solution {
    func isIsomorphic(_ s: String, _ t: String) -> Bool {
        guard s.count == t.count else { return false }

        var forward = [Character: Character]()
        var backward = [Character: Character]()

        for (a, b) in zip(s, t) {
            if let mapped = forward[a], mapped != b {
                return false
            }

            if let mapped = backward[b], mapped != a {
                return false
            }

            forward[a] = b
            backward[b] = a
        }

        return true
    }
}
