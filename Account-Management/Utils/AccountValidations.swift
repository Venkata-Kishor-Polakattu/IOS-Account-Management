import Foundation

class AccountValidations{
    
    func validateAccountToAdd(_ account: Account) throws{
        guard isStringValid(account.holderName ?? "") else {
            throw AccountValidationError.invalidHolderName
        }
        
        guard account.balance > 0 else {
            throw AccountValidationError.invalidBalance
        }
    }
    
    func isStringValid(_ text : String) -> Bool{
        return !text.trimmed.isEmpty
    }
    
    func validateAccountToUpdate(_ account: Account) throws {
        
        try validateAccountToAdd(account)
        
        
    }
}

extension String {
    var trimmed : String {
        self.trimmingCharacters(in: .whitespacesAndNewlines)
    }
}
