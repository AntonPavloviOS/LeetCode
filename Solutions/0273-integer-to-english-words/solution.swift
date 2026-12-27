class Solution {
    func numberToWords(_ num: Int) -> String {
        if num == 0 { return "Zero" }

        let belowTwenty = [
            "", "One", "Two", "Three", "Four", "Five",
            "Six", "Seven", "Eight", "Nine", "Ten",
            "Eleven", "Twelve", "Thirteen", "Fourteen",
            "Fifteen", "Sixteen", "Seventeen",
            "Eighteen", "Nineteen"
        ]

        let tens = [
            "", "", "Twenty", "Thirty", "Forty",
            "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"
        ]

        let scales = ["", "Thousand", "Million", "Billion"]

        func convert(_ n: Int) -> String {
            var words = [String]()
            let remainder = n % 100

            if n >= 100 {
                words.append(belowTwenty[n / 100])
                words.append("Hundred")
            }

            if remainder >= 20 {
                words.append(tens[remainder / 10])

                if remainder % 10 != 0 {
                    words.append(belowTwenty[remainder % 10])
                }
            } else if remainder > 0 {
                words.append(belowTwenty[remainder])
            }

            return words.joined(separator: " ")
        }

        var number = num
        var index = 0
        var result = [String]()

        while number > 0 {
            let chunk = number % 1000

            if chunk != 0 {
                let words = convert(chunk)

                result.append(
                    index == 0 ? words : words + " " + scales[index]
                )
            }

            number /= 1000
            index += 1
        }

        return result.reversed().joined(separator: " ")
    }
}
