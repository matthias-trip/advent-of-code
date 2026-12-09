struct Day04_2026: AdventChallenge {
    static var year: Int { 2026 }

    var data: String
    var barcodes: [[Character]] = []

    init(data: String) {
        self.data = data
        self.barcodes = data.split(separator: "\n").map(Array.init)
    }

    func fits(_ barcode: [Character], length: Int) -> Bool {
        var colors = Array<Character?>(repeating: nil, count: length)
        for (index, color) in barcode.enumerated() where color != "?" {
            if let existing = colors[index % length], existing != color {
                return false
            }
            colors[index % length] = color
        }
        return true
    }

    func shortestInstructions(_ barcode: [Character]) -> Int {
        (1...barcode.count).first { fits(barcode, length: $0) }!
    }

    func part1() async throws -> Any {
        barcodes.map(shortestInstructions).reduce(0, +)
    }

    func part2() async throws -> Any {
        shortestInstructions(barcodes.flatMap { $0 })
    }
}
