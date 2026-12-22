class AccountManger : AccountService {
    let validator = AccountValidations()
    
    var accounts : [Int : Account] = [:]
    
    
    func addAccount(_ account: Account)throws {
        try validator.validateAccountToAdd(account)
        
        accounts[account.accountNumber] = account
    }
    
    func editAccount(_ account: Account) throws {
    }
    
    func deleteAccount(_ accountNumber: Int) throws {
    }
}
