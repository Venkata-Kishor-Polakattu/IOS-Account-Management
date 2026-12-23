import Foundation

enum BankError: LocalizedError {
    case accountNotFound
    case invalidAmount
    case insufficientBalance
    case accountAlreadyExists
    case sameAccountTransfer
    case minimumBalance(minBal: Float)
    
    var errorDiscription: String {
        switch self{
        case .accountNotFound :
            return "Account Not Found"
        case .invalidAmount:
            return "Invalid Amount"
        case .insufficientBalance:
            return "Insufficient Balance"
        case .accountAlreadyExists:
            return "Account Already Present"
        case .sameAccountTransfer:
            return "Same Account Transfer"
        case .minimumBalance(minBal: let minBal):
            return "Minimum Balance Required \(minBal)"
        }
    }
}
