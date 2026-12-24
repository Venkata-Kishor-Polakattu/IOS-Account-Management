import Foundation

class AccountModel{
    let accountNumber : Int64
    let accountHolder : String
    let accountType : String
    let balance : Float
    
    init(accountNumber: Int64? = nil , accountHolder: String, accountType: AccountType, balance: Float) {
        self.accountNumber = accountNumber ?? MyUtils.makeTimeStampNumericID()
        self.accountHolder = accountHolder
        self.accountType = accountType.rawValue
        self.balance = balance
    }
}
