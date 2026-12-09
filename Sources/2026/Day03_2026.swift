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

    func part2() async throws -> Any {
        var squares = 0

        for pair in treePositions.combinations(ofCount: 2) {
            let a = pair[0], b = pair[1]
            let dRow = b.row - a.row
            let dCol = b.col - a.col

            for sign in [1, -1] {
                let c = Position(row: b.row + sign * dCol, col: b.col - sign * dRow)
                let d = Position(row: a.row + sign * dCol, col: a.col - sign * dRow)
                if treeSet.contains(c) && treeSet.contains(d) {
                    squares += 1
                }
            }
        }

        return squares / 4
    }
}
