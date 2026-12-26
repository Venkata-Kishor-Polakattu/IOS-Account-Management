protocol TransactionService {
    func addTransaction(toAccount: Account, amount: Double, transactionType: TransactionType)throws
    func deleteTransaction(transaction: Transaction) throws
}
