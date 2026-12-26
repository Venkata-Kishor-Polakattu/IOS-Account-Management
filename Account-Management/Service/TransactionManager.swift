internal import CoreData
import UIKit

class TransactionManager: TransactionService {
    private let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
    
    static let shared = TransactionManager()
    
    private init(){}
    
    func addTransaction(toAccount: Account, amount: Double, transactionType: TransactionType) throws {
        let transaction = Transaction(context: context)
        
        transaction.id = MyUtils.makeTimeStampNumericID()
        transaction.account = toAccount
        transaction.amount = amount
        transaction.type = transactionType.rawValue
        transaction.transactionDate = Date()
        try context.save()
        print("Transaction with id : \(transaction.id) saved successfully")
    }
    
    func deleteTransaction(transaction: Transaction) throws {
        context.delete(transaction)
        try context.save()
        print("Transaction id : \(transaction.id) deleted successfully")
    }
}
