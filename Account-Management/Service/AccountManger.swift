import UIKit
internal import CoreData

class AccountManger : AccountService {
    static let shared = AccountManger()
    
    private init() {}
    
    let validator = AccountValidations()
    
    var accounts : [AccountModel] = []
    let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
    
    
    
    
//    func addAccount(_ account: AccountModel)throws {
//        try validator.validateAccountToAdd(account)
//        
//        accounts.append(account)
//    }
    func addAccount(holderName: String, balance: Float, accountType: AccountType) throws {
        let accountModel = AccountModel(accountHolder: holderName, accountType: accountType, balance: balance)
        try validator.validateAccountToAdd(accountModel)
        
        let account = Account(context: context)
        
        account.holderName = accountModel.accountHolder
        account.accountNumber = accountModel.accountNumber
        account.accountType = accountModel.accountType
        account.balance = accountModel.balance
        
        do {
            try context.save()
            print("Account saved successfully")
        }catch {
            context.delete(account)
            throw error
        }
    }
    
    func editAccount(_ account: AccountModel) throws {
        let index = try findAccountIndex(account.accountNumber)
        try validator.validateAccountToAdd(account)
        accounts[index] = account
    }
    
    func deleteAccount(_ accountNumber: Int) throws {
        let index = try findAccountIndex(Int64(accountNumber))
        accounts.remove(at: index)
    }
    
    func findAccount(_ accountNumber: Int64) throws -> AccountModel {
        let index = try findAccountIndex(accountNumber)
        return accounts[index]
    }
    
    func findAccountIndex(_ accountNumber: Int64) throws -> Int {
        guard let index = accounts.firstIndex(where: { $0.accountNumber == accountNumber }) else {
                throw BankError.accountNotFound
            }
        return index
    }
}
