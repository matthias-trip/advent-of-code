import Foundation

struct Day05_2026: AdventChallenge {
    static var year: Int { 2026 }

    var data: String
    var buttons: [String] = []

    init(data: String) {
        self.data = data
        self.buttons = data.matches(of: /\[([^\]]+)\]/).map { String($0.1) }
    }

    func press(_ button: String, on value: Int) -> Int {
        let digits = String(value)

        if button == "oct" {
            return Int(String(value, radix: 8))!
        }
        if button == "bksp" {
            return digits.count == 1 ? 0 : Int(digits.dropLast())!
        }
        if button.hasPrefix("*") {
            return value * Int(button.dropFirst())!
        }
        if button.hasPrefix("/") {
            return value / Int(button.dropFirst())!
        }
        if button.contains("->") {
            let parts = button.components(separatedBy: "->")
            return Int(digits.replacingOccurrences(of: parts[0], with: parts[1]))!
        }
        return value == 0 ? Int(button)! : Int(digits + button)!
    }

    func reachable(presses: Int) -> Set<Int> {
        var seen: Set<Int> = [0]
        var current: Set<Int> = [0]

        for _ in 0..<presses {
            current = Set(current.flatMap { value in buttons.map { press($0, on: value) } })
            seen.formUnion(current)
        }

        return seen
    }

    func part1() async throws -> Any {
        reachable(presses: 3).reduce(0, +)
    }
}
