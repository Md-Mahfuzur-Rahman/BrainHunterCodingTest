import Foundation

func clockAngle(hour: Int, minute: Int) -> Double {
    // Write your code here
    guard hour >= 0 && hour <= 23 else { return 0.0 }
    guard minute >= 0 && minute <= 59 else { return 0.0 }
    
    let hourAngel:Double = 30.0 * Double(hour % 12) + 0.5 * Double(minute) 
    let minAngel:Double = 6.0 * Double(minute) 
    let diffAngle = abs(hourAngel - minAngel)
    
    return min(diffAngle, 360.0 - diffAngle)  
    
    // Time complexity : O(1)
    // space complexity : O(1)
}

// --- Do not modify below this line ---
if let line = readLine() {
    let parts = line.split(separator: " ").compactMap { Int($0) }
    if parts.count >= 2 {
        let result = clockAngle(hour: parts[0], minute: parts[1])
        // Formats whole numbers without ".0" (e.g., 75) and keeps decimals (e.g., 157.5)
        if result.truncatingRemainder(dividingBy: 1) == 0 {
            print(Int(result))
        } else {
            print(result)
        }
    }
}
