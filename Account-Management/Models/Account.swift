import Foundation

class Account{
    let accountNumber : Int
    let accountHolder : String
    let accountType : String
    let balance : Float
    
    init(accountNumber: Int? = nil , accountHolder: String, accountType: AccountType, balance: Float) {
        self.accountNumber = accountNumber ?? Int(MyUtils.makeTimeStampNumericID())
        self.accountHolder = accountHolder
        self.accountType = accountType.rawValue
        self.balance = balance
    }
}
