import Foundation

class MyUtils{
    public static func makeTimeStampNumericID() -> Int64{
        let millis = Int64(Date().timeIntervalSince1970 * 100)
        let suffix  = Int64.random(in: 100...999)
        return millis * 1000 + suffix
    }
}
