enum TransactionType: String, Identifiable {
    case deposit = "DEPOSIT"
    case withdraw = "WITHDRAW"
    case transfer = "TRANSAFER"
    
    var id : String {rawValue}
}
