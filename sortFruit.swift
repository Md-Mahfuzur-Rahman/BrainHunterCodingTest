import Foundation

func sortFruit(_ fruit: [String]) -> Int {
    // Write your code here
    var fruits = fruit 
    var swapDone = true 
    var swapCount = 0 
    guard fruit.count > 0 else { return 0 }
    
    while swapDone {
      swapDone = false 
      print(" fruits = \(fruits)")
      
      for i in 0..<(fruits.count-1) {
        if fruits[i] == "o" && fruits[i+1] == "a" {
          var str = fruits[i+1]
          fruits[i+1] = fruits[i]
          fruits[i] = str
          swapDone = true 
          swapCount += 1 
        }
      }
      //print("fruits = \(fruits) ")
    }
    // time complexity : Best case : O(n) || worst case : O(n^2) 
    // space complexity : O(n)
    // similar known algo : it is similar to Bubble sort algo 
    
    return swapCount
}

// --- Do not modify below this line ---
if let line = readLine() {
    // Cleans brackets, quotes, and commas so both `o a a` and `["o", "a", "a"]` work
    let cleaned = line.replacingOccurrences(of: "[", with: "")
                      .replacingOccurrences(of: "]", with: "")
                      .replacingOccurrences(of: "\"", with: "")
                      .replacingOccurrences(of: "'", with: "")
                      .replacingOccurrences(of: ",", with: " ")
    
    let fruit = cleaned.split(separator: " ").map { String($0) }
    print(sortFruit(fruit))
} else {
    print(sortFruit([]))
}
