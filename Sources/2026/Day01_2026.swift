import Algorithms

struct Day01_2026: AdventChallenge {
    static var year: Int { 2026 }

    var data: String
    var counts: [Int: Int] = [:]

    init(data: String) {
        self.data = data
        for id in data.components(separatedBy: "\n").compactMap({ Int($0) }) {
            counts[id, default: 0] += 1
        }
    }

    func part1() async throws -> Any {
        counts
            .max(count: 3, sortedBy: { $0.value < $1.value })
            .reduce(1) { $0 * $1.key }
    }

    func part2() async throws -> Any {
        counts
            .min(count: 3, sortedBy: { $0.value < $1.value })
            .reduce(1) { $0 * $1.key }
    }
}
