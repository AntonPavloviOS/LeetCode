class Solution {
    func isPalindrome(_ x: Int) -> Bool {
        if x < 0 || (x % 10 == 0 && x != 0) {
            return false
        }

        var number = x
        var reversed = 0

        while number > reversed {
            reversed = reversed * 10 + number % 10
            number /= 10
        }

        return number == reversed || number == reversed / 10
    }
}
