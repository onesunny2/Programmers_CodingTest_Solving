import Foundation

func solution(_ numbers:[Int], _ hand:String) -> String {
    
    var answer = ""
    var position: [Int: (Int, Int)] = [1: (0, 0), 2: (0, 1), 3: (0, 2), 4: (1, 0), 5: (1, 1), 6: (1, 2), 7: (2, 0), 8: (2, 1), 9: (2, 2), 0: (3, 1)]
    
    var 현재왼손위치: (Int, Int) = (3, 0)
    var 현재오른손위치: (Int, Int) = (3, 2)
    
    for number in numbers {
        // 만약 1, 4, 7이라면 -> L
        if number == 1 || number == 4 || number == 7 {
            answer += "L"
            현재왼손위치 = position[number]!
        } else if number == 3 || number == 6 || number == 9 {
            // 만약 3, 6, 9 라면 -> R
            answer += "R"
            현재오른손위치 = position[number]!
        } else {
            // 그 외 숫자라면 -> 어디가 더 가까운지 판별하기
            let current = position[number]!
            let 왼손거리 = abs(현재왼손위치.0 - current.0) + abs(현재왼손위치.1 - current.1)
            let 오른손거리 = abs(현재오른손위치.0 - current.0) + abs(현재오른손위치.1 - current.1)
            
            if 왼손거리 < 오른손거리 {
                answer += "L"
                현재왼손위치 = position[number]!
            } else if 왼손거리 > 오른손거리 {
                answer += "R"
                현재오른손위치 = position[number]!
            } else {
                // 둘의 거리가 같으면 -> 현재 무슨잡이인지
                if hand == "left" {
                    answer += "L"
                    현재왼손위치 = position[number]!
                } else {
                    answer += "R"
                    현재오른손위치 = position[number]!
                }
            }
        }
    }
    
    return answer
}