class Solution {
    func isHappy(_ n: Int) -> Bool {
        var seen = Set<Int>()
        var number = n

        while number != 1 && !seen.contains(number) {
            seen.insert(number)

            var sum = 0
            while number > 0 {
                let digit = number % 10
                sum += digit * digit
                number /= 10
            }

            number = sum
        }

        return number == 1
    }
}
