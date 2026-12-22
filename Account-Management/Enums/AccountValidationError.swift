import Foundation
enum AccountValidationError : LocalizedError{
    case invalidHolderName
    case invalidBalance
    case invalidAccoutType
    
    var errorDiscription : String? {
        switch self{
        case .invalidHolderName:
            return "Please enter a valid account holder name"
        case .invalidBalance:
            return "Balance must be greater than 0"
        case .invalidAccoutType:
            return "Choose SAVINGS or CURRENT"
        }
    }
}
