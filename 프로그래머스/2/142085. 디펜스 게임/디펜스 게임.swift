import Foundation

func solution(_ n:Int, _ k:Int, _ enemy:[Int]) -> Int {
    var 남은병사 = n
    var 무적권 = k
    var heap = Heap<Int>()
    
    for (i, value) in enemy.enumerated() {
        heap.insert(with: value)
        남은병사 -= value
        
        if 남은병사 < 0 {
            if 무적권 > 0 {
                남은병사 += heap.delete()! // 가장 큰 wave 무적 처리
                무적권 -= 1
            } else {
                return i
            }
        }
    }
    return enemy.count
}

struct Heap<T: Comparable> {
    private var elements: [T?] = [nil]
    private var size = 0

    var top: T? {
        size > 0 ? elements[1] : nil
    }

    var isEmpty: Bool {
        size == 0
    }

    // 최대 힙 insert
    mutating func insert(with element: T) {
        elements.append(element)
        size += 1
        var index = size
        while index > 1 {
            let parent = index / 2
            if elements[parent]! >= elements[index]! { break }
            elements.swapAt(parent, index)
            index = parent
        }
    }

    // 최대 힙 delete
    @discardableResult
    mutating func delete() -> T? {
        if size == 0 { return nil }
        let pop = elements[1]
        elements[1] = elements[size]
        elements.removeLast()
        size -= 1

        var index = 1
        while index * 2 <= size {
            let lc = index * 2, rc = index * 2 + 1
            var c = lc
            if rc <= size && elements[lc]! < elements[rc]! {
                c = rc
            }
            if elements[index]! >= elements[c]! { break }
            elements.swapAt(index, c)
            index = c
        }
        return pop
    }
}