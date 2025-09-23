import Foundation

let input = readLine()!.split(separator: " ").map { Int($0)! }
let n = input[0], k = input[1]

var visited = Array(repeating: false, count: 100001)
var queue: [(pos: Int, time: Int)] = []
var head = 0

queue.append((n, 0))
visited[n] = true

while head < queue.count {
    let (pos, time) = queue[head]
    head += 1

    if pos == k {
        print(time)
        break
    }

    let nextMoves = [pos - 1, pos + 1, pos * 2]
    for next in nextMoves {
        if next >= 0 && next <= 100000 && !visited[next] {
            visited[next] = true
            queue.append((next, time + 1))
        }
    }
}