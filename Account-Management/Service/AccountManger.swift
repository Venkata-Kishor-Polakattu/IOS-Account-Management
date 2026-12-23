class AccountManger : AccountService {
    static let shared = AccountManger()
    
    private init() {}
    
    let validator = AccountValidations()
    
    var accounts : [Account] = []
    
    
    func addAccount(_ account: Account)throws {
        try validator.validateAccountToAdd(account)
        
        accounts.append(account)
    }
    
    func editAccount(_ account: Account) throws {
        let index = try findAccountIndex(account.accountNumber)
        try validator.validateAccountToAdd(account)
        accounts[index] = account
    }
    
    func deleteAccount(_ accountNumber: Int) throws {
        let index = try findAccountIndex(accountNumber)
        accounts.remove(at: index)
    }
    
    func findAccount(_ accountNumber: Int) throws -> Account {
        let index = try findAccountIndex(accountNumber)
        return accounts[index]
    }
    
    func findAccountIndex(_ accountNumber: Int) throws -> Int {
        guard let index = accounts.firstIndex(where: { $0.accountNumber == accountNumber }) else {
                throw BankError.accountNotFound
            }
        return index
    }
}
