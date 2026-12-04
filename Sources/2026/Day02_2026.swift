import Algorithms

struct Day02_2026: AdventChallenge {
    static var year: Int { 2026 }

    var data: String
    var program: [Int] = []

    init(data: String) {
        self.data = data
        let colors = Array("roygbv")
        self.program = data.compactMap { colors.firstIndex(of: $0) }
    }

    func steps(from position: Int, to color: Int) -> Int {
        let steps = (color - position + 6) % 6
        return steps == 0 ? 6 : steps
    }

    func part1() async throws -> Any {
        var position = 0
        var distance = 0

        for color in program {
            distance += steps(from: position, to: color)
            position = color
        }

        return distance
    }

    func part2() async throws -> Any {
        var remaining = Array(repeating: 0, count: 6)
        for color in program {
            remaining[color] += 1
        }

        var position = 0
        var distance = 0

        for _ in program {
            for offset in 0..<6 {
                let color = (position - offset + 6) % 6
                if remaining[color] > 0 {
                    remaining[color] -= 1
                    distance += steps(from: position, to: color)
                    position = color
                    break
                }
            }
        }

        return distance
    }
}
