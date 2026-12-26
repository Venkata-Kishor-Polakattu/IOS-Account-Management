import UIKit

class AccountDetailsViewController: UIViewController, UITableViewDataSource,  UITableViewDelegate{
    
    var account: Account!
    
    let holderNameLabel = UILabel()
    let accountTypeLabel = UILabel()
    let accountNumberLabel = UILabel()
    let balanceLabel = UILabel()
    let editButton = UIButton(type: .system)
    let deleteButton = UIButton(type: .system)
    let withDrawButton = UIButton(type: .system)
    let depositButton = UIButton(type: .system)
    
    let transactionLabel = UILabel()
    let transactionTableView = UITableView()
    var transactions : [Transaction] {
        let transactionSet = account.transactions as? Set<Transaction> ?? []
        
        return transactionSet.sorted {
            $0.transactionDate!  > $1.transactionDate!
        }
    }
    
    let accountManager = AccountManger.shared
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Account Details"
        view.backgroundColor = .systemGroupedBackground
        
        setupUI()
        setupActions()
        displayAccountDetails()
    }
    
    private func setupUI(){
        editButton.setTitle("Edit", for: .normal)
        deleteButton.setTitle("Delete", for: .normal)
        withDrawButton.setTitle("Withdraw Money", for: .normal)
        depositButton.setTitle("Deposit Money", for: .normal)
        
        editButton.backgroundColor = .blue
        deleteButton.backgroundColor = .red
        depositButton.backgroundColor = .systemGreen
        withDrawButton.backgroundColor = .darkGray
        
        [editButton, deleteButton, withDrawButton, depositButton].forEach{
            $0.setTitleColor(.white, for: .normal)
            $0.layer.cornerRadius = 8
        }
        
        transactionLabel.text = "Transactions History"
        transactionTableView.delegate = self
        transactionTableView.dataSource = self
        transactionTableView.heightAnchor.constraint(equalToConstant: 300).isActive = true
        
        let buttonStack = UIStackView(arrangedSubviews: [editButton, deleteButton])
        buttonStack.axis = .horizontal
        buttonStack.spacing = 12
        buttonStack.distribution = .fillEqually
        buttonStack.heightAnchor.constraint(equalToConstant: 45).isActive = true
        
        let transactionsButtonStack = UIStackView(arrangedSubviews: [depositButton, withDrawButton])
        transactionsButtonStack.axis = .horizontal
        transactionsButtonStack.spacing = 10
        transactionsButtonStack.distribution = .fillEqually
        transactionsButtonStack.heightAnchor.constraint(equalToConstant: 45).isActive = true
    
        
        let stackView = UIStackView(arrangedSubviews: [holderNameLabel,accountTypeLabel,accountNumberLabel,balanceLabel,buttonStack, transactionsButtonStack, transactionLabel, transactionTableView])
        
        stackView.axis = .vertical
        stackView.spacing = 20
        stackView.alignment = .fill
        
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 30),
            stackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            stackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
    }
    
    private func setupActions(){
        editButton.addTarget(self, action: #selector(editAccount), for: .touchUpInside)
        
        deleteButton.addTarget(self, action: #selector(deleteAccount), for: .touchUpInside)
        
        withDrawButton.addTarget(self, action: #selector(performTransaction(_ :)), for: .touchUpInside)
        depositButton.addTarget(self, action: #selector(performTransaction(_ :)), for: .touchUpInside)
    }
    
    @objc func editAccount(){
        let editVC = ViewController()
        editVC.existingAccount = account
        editVC.isEditOperation = true
        navigationController?.pushViewController(editVC, animated: true)
    }
    
    @objc func performTransaction(_ sender: UIButton){
        let isDepositeTransaction = (sender == depositButton)
        let transactionVC = TransactionViewController(isDeposit: isDepositeTransaction, account: account)
        navigationController?.pushViewController(transactionVC, animated: true)
    }
    
    @objc func deleteAccount(){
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
    }
    
    private func displayAccountDetails() {
        holderNameLabel.text = "Account Holder : \(account.holderName!)"
        accountTypeLabel.text = "Account Type : \(account.accountType!)"
        accountNumberLabel.text = "Account Number : \(account.accountNumber)"
        balanceLabel.text = "Balance : \(account.balance)"
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
       return transactions.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell(style: .subtitle, reuseIdentifier: nil)
        
        let transaction = transactions[indexPath.row]
        
        cell.textLabel?.text = transaction.type
        cell.detailTextLabel?.text = "\(transaction.amount)"
        return cell
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        print("Account Details view is reloaded")
        displayAccountDetails()
        transactionTableView.reloadData()
    }
    
    func updateAccountDetails(_ accountNumber: Int64) throws {
        let foundAccount : Account?
        do {
            foundAccount = try accountManager.fetchAccount(accountNumber)
            guard foundAccount != nil else {
                present(MyUtils.showAlert(message: BankError.accountNotFound.errorDiscription, type: .warning), animated: true)
                return
            }
            account = foundAccount
        }catch {
            present(MyUtils.showAlert(message: "Failed To Update Account", type: .error), animated: true)
            return
        }
        displayAccountDetails()
    }
    
}
