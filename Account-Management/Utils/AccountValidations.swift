import Foundation

class AccountValidations{
    
    func validateAccountToAdd(_ account: Account) throws{
        guard isStringValid(account.accountHolder) else {
            throw AccountValidationError.invalidHolderName
        }
        
        guard account.Balance > 0 else {
            throw AccountValidationError.invalidBalance
        }
    }
    
    func isStringValid(_ text : String) -> Bool{
        return !text.trimmed.isEmpty
    }
}

extension String {
    var trimmed : String {
        self.trimmingCharacters(in: .whitespacesAndNewlines)
    }
}
