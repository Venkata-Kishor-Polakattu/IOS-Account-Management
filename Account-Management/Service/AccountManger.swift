import UIKit
internal import CoreData

class AccountManger : AccountService {
    static let shared = AccountManger()
    
    private init() {}
    
    let validator = AccountValidations()
    
    var accounts : [Account] = []
    let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
    

    
    func addAccount(holderName: String, balance: Float, accountType: AccountType) throws {
        
        let account = Account(context: context)
        
        account.holderName = holderName
        account.accountNumber = MyUtils.makeTimeStampNumericID()
        account.accountType = accountType.rawValue
        account.balance = balance
        try validator.validateAccountToAdd(account)
        
        do {
            try context.save()
            print("Account saved successfully")
        }catch {
            context.delete(account)
            throw error
        }
    }
    
    func fetchAccounts() throws{
        let fetRequest = NSFetchRequest<Account>(entityName: "Account")
        accounts = try context.fetch(fetRequest)
    }
    
    func editAccount(account: Account, holderName: String, balance: Float, accountType: AccountType) throws {
        
        account.holderName = holderName
        account.accountType = accountType.rawValue
        account.balance = balance
        //let index = try findAccountIndex(accountNumber)
        try validator.validateAccountToAdd(account)
        try context.save()
        
    }
    
    func deleteAccount(_ account: Account) throws {
        context.delete(account)
        try context.save()
        print("Account Deleted Successfully: \(account.accountNumber)")
    }
    
    func fetchAccount(_ accountNumber: Int64) throws -> Account? {
        let fetchRequest = NSFetchRequest<Account>(entityName: "Account")
        
        fetchRequest.predicate = NSPredicate(format: "accountNumber == %lld", accountNumber)
        
        fetchRequest.fetchLimit = 1
        return try context.fetch(fetchRequest).first
    }
}
