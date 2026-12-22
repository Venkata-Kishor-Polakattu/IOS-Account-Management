protocol AccountService {
    func addAccount(_ account: Account) throws
    func editAccount(_ account: Account) throws
    func deleteAccount(_ accountNumber: Int) throws
}
