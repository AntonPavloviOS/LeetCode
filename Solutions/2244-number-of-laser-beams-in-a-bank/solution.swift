class Solution {
    func numberOfBeams(_ bank: [String]) -> Int {
        var previous = 0
        var beams = 0

        for row in bank {
            let devices = row.utf8.reduce(0) {
                $0 + ($1 == 49 ? 1 : 0)
            }

            if devices == 0 { continue }

            beams += previous * devices
            previous = devices
        }

        return beams
    }
}
