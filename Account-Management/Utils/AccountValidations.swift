import Foundation

class AccountValidations{
    
    func validateAccountToAdd(_ account: AccountModel) throws{
        guard isStringValid(account.accountHolder) else {
            throw AccountValidationError.invalidHolderName
        }
        
        guard account.balance > 0 else {
            throw AccountValidationError.invalidBalance
        }
    }
    
    func isStringValid(_ text : String) -> Bool{
        return !text.trimmed.isEmpty
    }
    
    func validateAccountToUpdate(_ account: AccountModel) throws {
        
        try validateAccountToAdd(account)
        
        
    }
}

extension String {
    var trimmed : String {
        self.trimmingCharacters(in: .whitespacesAndNewlines)
    }
}
