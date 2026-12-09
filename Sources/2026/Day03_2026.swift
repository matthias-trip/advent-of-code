import Algorithms

struct Day03_2026: AdventChallenge {
    static var year: Int { 2026 }

    var data: String
    var trees: [[Bool]] = []
    var treePositions: [Position] = []
    var treeSet: Set<Position> = []

    init(data: String) {
        self.data = data
        self.trees = data
            .split(separator: "\n")
            .map { line in line.map { $0 == "#" } }

        for row in trees.indices {
            for col in trees[row].indices where trees[row][col] {
                treePositions.append(Position(row: row, col: col))
            }
        }
        self.treeSet = Set(treePositions)
    }

    func part1() async throws -> Any {
        let rows = trees.count
        let cols = trees[0].count
        var squares = 0

        for row in 0..<rows {
            for col in 0..<cols {
                for size in 1..<min(rows - row, cols - col) {
                    if trees[row][col] && trees[row][col + size] && trees[row + size][col] && trees[row + size][col + size] {
                        squares += 1
                    }
                }
            }
        }

        return squares
    }
}
