import Foundation

let path = "Puzzle11_Swift/input.txt"

if let text = try? String(contentsOfFile: path) {
    let lines = text.split(separator: "\n")
    print(lines)
} else {
    print("Cannot open input.txt")
}
