protocol AccountService {
    func findAccount(_ accountNumber: Int64) throws -> AccountModel
    //func addAccount(_ account: AccountModel) throws
    func addAccount(holderName: String, balance: Float, accountType: AccountType) throws
    func editAccount(_ account: AccountModel) throws
    func deleteAccount(_ accountNumber: Int) throws
}
