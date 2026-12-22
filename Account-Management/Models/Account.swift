import Foundation

class Account{
    let accountNumber : Int
    let accountHolder : String
    let accountType : String
    let Balance : Float
    
    init(accountHolder: String, accountType: AccountType, Balance: Float) {
        self.accountNumber = Int(MyUtils.makeTimeStampNumericID())
        self.accountHolder = accountHolder
        self.accountType = accountType.rawValue
        self.Balance = Balance
    }
}
