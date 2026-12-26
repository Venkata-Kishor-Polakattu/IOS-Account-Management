import UIKit

class TransactionViewController: UIViewController {
    let isDeposit : Bool
    let account : Account
    
    let transactionManager = TransactionManager.shared
    
    let action : String
    
    init(isDeposit: Bool, account: Account) {
        self.account = account
        self.isDeposit = isDeposit
        action = isDeposit ? "Deposit" : "Withdraw"
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    let accountNumberLabel = UILabel()
    let balanceField = UITextField()
    let withDrawOrDepositButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        print("View is loaded")
        
        title = "Perform Transaction"
        view.backgroundColor = .systemGroupedBackground
        
        setupUI()
        setupConstraints()
        setupActions()
    }
    
    func setupUI(){
        accountNumberLabel.text = String("Acc No : \(account.accountNumber)")
        accountNumberLabel.translatesAutoresizingMaskIntoConstraints = false
        accountNumberLabel.layer.cornerRadius = 8
        accountNumberLabel.font = .systemFont(ofSize: 16)
        view.addSubview(accountNumberLabel)
        
        balanceField.placeholder = "Enter \(action) Amount"
        balanceField.font = .systemFont(ofSize: 16)
        balanceField.translatesAutoresizingMaskIntoConstraints = false
        balanceField.layer.cornerRadius = 8
        balanceField.borderStyle = .roundedRect
        balanceField.keyboardType = .numberPad
        view.addSubview(balanceField)
        
        
        withDrawOrDepositButton.setTitle(action, for: .normal)
        withDrawOrDepositButton.setTitleColor(.white, for: .normal)
        withDrawOrDepositButton.isEnabled = false
        withDrawOrDepositButton.alpha = 0.5
        withDrawOrDepositButton.layer.cornerRadius = 15
        withDrawOrDepositButton.translatesAutoresizingMaskIntoConstraints = false
        withDrawOrDepositButton.backgroundColor = isDeposit ? .systemGreen : .darkGray
        view.addSubview(withDrawOrDepositButton)
    }
    
    func setupConstraints(){
        NSLayoutConstraint.activate([
            accountNumberLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor,constant: 20),
            accountNumberLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor,constant: 20),
            accountNumberLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor,constant: -20),
            accountNumberLabel.heightAnchor.constraint(equalToConstant: 45)
        ])
        
        
        NSLayoutConstraint.activate(([
            balanceField.topAnchor.constraint(equalTo: accountNumberLabel.bottomAnchor, constant: 20),
            balanceField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            balanceField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            balanceField.heightAnchor.constraint(equalToConstant: 45)
        ]))
        
        NSLayoutConstraint.activate([
            withDrawOrDepositButton.topAnchor.constraint(equalTo: balanceField.topAnchor, constant: 60),
            withDrawOrDepositButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            withDrawOrDepositButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            withDrawOrDepositButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    func setupActions() {
        balanceField.addTarget(self, action: #selector(validateBalance), for: .editingChanged)
        
        withDrawOrDepositButton.addTarget(self, action: #selector(frontLineConfirmation), for: .touchUpInside)
    }
    
    @objc func validateBalance(){
        guard let balance = Double(balanceField.text ?? ""), balance > 0 else {
            withDrawOrDepositButton.isEnabled = false
            withDrawOrDepositButton.alpha = 0.5
            return
        }
        withDrawOrDepositButton.isEnabled = true
        withDrawOrDepositButton.alpha = 1.0
    }
    
    @objc func frontLineConfirmation(){
        /*
         let alert = UIAlertController(title: "Delete Account", message: "Are you sure you want to delete this account?", preferredStyle: .alert)
         
         alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
         alert.addAction(UIAlertAction(title: "Delete", style: .destructive){ _ in
             do {
                 try self.accountManager.deleteAccount(self.account)
                 self.navigationController?.popViewController(animated: true)
             }catch{
                 self.present(MyUtils.showAlert(message: "Failed to delete the account", type: .error), animated: true)
             }
         })
         present(alert, animated: true)
         */
        
        let alert = UIAlertController(title: "\(action) Amount", message: "Are you sure to \(action) Amount", preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: action, style: .destructive) { _ in
            self.performOperation()
        })
        present(alert, animated: true)
    }
    
    func performOperation(){
        guard let text = balanceField.text,
                  let amount = Float(text),
                  amount > 0 else {
            present(MyUtils.showAlert(message: "Enter Valid amount", type: .warning), animated: true)
            return
        }
        do {
            try transactionManager.addTransaction(toAccount: account, amount: Double(amount), transactionType: isDeposit ? .deposit : .withdraw)
            
            if isDeposit {
                account.balance += amount
            }else {
                account.balance -= amount
            }
            
            do {
                try AccountManger.shared.saveContext()
            }catch {
                present(MyUtils.showAlert(message: "Failed Transaction", type: .error), animated: true)
            }
            
            present(MyUtils.showAlert(message: "Successfully \(isDeposit ? "Deposited" : "Withdrawed") money", type: .success), animated: true)
        }catch {
            present(MyUtils.showAlert(message: "Transaction Failed", type: .error), animated: true)
            return
        }
        self.navigationController?.popViewController(animated: true)
    }
}
