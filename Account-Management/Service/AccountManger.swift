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
    }
    
    func deleteAccount(_ accountNumber: Int) throws {
    }
}
