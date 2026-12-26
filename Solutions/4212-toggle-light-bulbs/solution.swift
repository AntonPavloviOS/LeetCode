class Solution {
    func toggleLightBulbs(_ bulbs: [Int]) -> [Int] {
        var states = [Bool](repeating: false, count: 101)

        for bulb in bulbs {
            states[bulb].toggle()
        }

        return (1...100).filter { states[$0] }
    }
}
