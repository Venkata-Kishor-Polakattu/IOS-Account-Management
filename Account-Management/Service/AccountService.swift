protocol AccountService {
    func addAccount(holderName: String, balance: Float, accountType: AccountType) throws
    func editAccount(account: Account, holderName: String, balance: Float, accountType: AccountType) throws
    func deleteAccount(_ account: Account) throws
}
