import UIKit

class AccountDetailsViewController: UIViewController {
    var account: Account!
    
    let holderNameLabel = UILabel()
    let accountTypeLabel = UILabel()
    let accountNumberLabel = UILabel()
    let balanceLabel = UILabel()
    let editButton = UIButton(type: .system)
    let deleteButton = UIButton(type: .system)
    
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
        
        editButton.backgroundColor = .blue
        deleteButton.backgroundColor = .red
        
        [editButton, deleteButton].forEach{
            $0.setTitleColor(.white, for: .normal)
            $0.layer.cornerRadius = 8
        }
        
        let buttonStack = UIStackView(arrangedSubviews: [editButton, deleteButton])
        buttonStack.axis = .horizontal
        buttonStack.spacing = 12
        buttonStack.distribution = .fillEqually
        buttonStack.heightAnchor.constraint(equalToConstant: 45).isActive = true
        buttonStack.widthAnchor.constraint(equalToConstant: 150).isActive = true
    
        
        let stackView = UIStackView(arrangedSubviews: [holderNameLabel,accountTypeLabel,accountNumberLabel,balanceLabel,buttonStack])
        
        stackView.axis = .vertical
        stackView.spacing = 20
        stackView.alignment = .leading
        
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
    }
    
    @objc func editAccount(){
        let editVC = ViewController()
        editVC.existingAccount = account
        editVC.isEditOperation = true
        navigationController?.pushViewController(editVC, animated: true)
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
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        print("Account Details view is reloaded")
        displayAccountDetails()
    }
    
    func updateAccountDetails(_ accountNumber: Int64) throws {
        let foundAccount : Account?
        do {
            foundAccount = try accountManager.fetchAccount(accountNumber)
            guard foundAccount != nil else {
                throw BankError.accountNotFound
            }
            account = foundAccount
        }catch {
            throw error
        }
        displayAccountDetails()
    }
    
}
