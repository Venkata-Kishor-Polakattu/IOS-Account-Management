import UIKit

class ViewController: UIViewController {
    
    let accountManager = AccountManger()

    let holderNameField = UITextField()
    let balanceField = UITextField()
    let accountTypeButton = UIButton(type: .system)
    let submitButton = UIButton()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Account Management"
        view.backgroundColor = .systemOrange
        
        setupUI()
        setupConstraints()
        setupActions()
    }
    
    func setupUI(){
        holderNameField.placeholder = "Enter Account Holder name"
        holderNameField.translatesAutoresizingMaskIntoConstraints = false
        holderNameField.borderStyle = .roundedRect
        holderNameField.font = .systemFont(ofSize: 16)
        holderNameField.autocapitalizationType = .words
        view.addSubview(holderNameField)
        
        
        balanceField.placeholder = "Enter Amount"
        balanceField.translatesAutoresizingMaskIntoConstraints = false
        balanceField.borderStyle = .roundedRect
        balanceField.font = .systemFont(ofSize: 16)
        balanceField.keyboardType = .decimalPad
        view.addSubview(balanceField)
        
        
        resetAccountType()
        accountTypeButton.translatesAutoresizingMaskIntoConstraints = false
        accountTypeButton.semanticContentAttribute = .forceRightToLeft
        accountTypeButton.setTitleColor(.darkGray, for: .normal)
        accountTypeButton.backgroundColor = .systemGray4
        accountTypeButton.layer.cornerRadius = 8
        view.addSubview(accountTypeButton)
        
        
        submitButton.setTitle("Submit", for: .normal)
        submitButton.translatesAutoresizingMaskIntoConstraints = false
        submitButton.backgroundColor = .systemBlue
        submitButton.layer.cornerRadius = 15
        view.addSubview(submitButton)
    }
    
    func resetAccountType(){
        accountTypeButton.setTitle("Select Account Type ", for: .normal)
        accountTypeButton.setImage(UIImage(systemName: "chevron.up"), for: .normal)
    }
    
    func setupConstraints(){
        NSLayoutConstraint.activate([
                holderNameField.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor,constant: 20),
                holderNameField.leadingAnchor.constraint(equalTo: view.leadingAnchor,constant: 20),
                holderNameField.trailingAnchor.constraint(equalTo: view.trailingAnchor,constant: -20),
                holderNameField.heightAnchor.constraint(equalToConstant: 45)
            ])
        
        
        NSLayoutConstraint.activate(([
            balanceField.topAnchor.constraint(equalTo: holderNameField.bottomAnchor, constant: 20),
            balanceField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            balanceField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            balanceField.heightAnchor.constraint(equalToConstant: 45)
        ]))
        
        
        NSLayoutConstraint.activate([
            accountTypeButton.topAnchor.constraint(equalTo: balanceField.bottomAnchor, constant: 20),
            accountTypeButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            accountTypeButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            accountTypeButton.heightAnchor.constraint(equalToConstant: 45)
        ])
        
        
        NSLayoutConstraint.activate([
            submitButton.topAnchor.constraint(equalTo: accountTypeButton.bottomAnchor, constant: 35),
            submitButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            submitButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            submitButton.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
    
    func setupActions(){
        accountTypeButton.addTarget(self, action: #selector(showAccountTypes), for: .touchUpInside)
        submitButton.addTarget(self, action: #selector(submitAccount), for: .touchUpInside)
    }
    
    @objc func submitAccount(){
        print("Submit Button is clicked")
        let holderName = holderNameField.text ?? ""
            let accountType = AccountType(
                rawValue: accountTypeButton.currentTitle ?? ""
            ) ?? .CURRENT

            let balance = Float(balanceField.text ?? "") ?? 0

            let account = Account(
                accountHolder: holderName,
                accountType: accountType,
                Balance: balance
            )
        
        do {
            try accountManager.addAccount(account)
            showAlert(message: "Account Added successfully")
            assignDefaultValues()
        }catch let error as AccountValidationError{
            showAlert(message: error.localizedDescription)
        }catch {
            showAlert(message: "Something went wrong")
        }
    }
    
    func assignDefaultValues(){
        holderNameField.text = ""
        balanceField.text = ""
        resetAccountType()
    }
    
    func showAlert(message: String){
        let alert = UIAlertController(title: "Account Management", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        
        present(alert, animated: true)
    }
    
    @objc func showAccountTypes(){
        let alert = UIAlertController(title: "Select Account Type", message: nil, preferredStyle: .actionSheet)
        
        let accountTypes = ["SAVINGS","CURRENT"]
        for type in accountTypes{
            let action = UIAlertAction(title: type, style: .default){_ in
                self.accountTypeButton.setTitle(type, for: .normal)
                print("Selected Account: \(type)")
            }
            
            alert.addAction(action)
        }
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        
        if let popOver = alert.popoverPresentationController{
            popOver.sourceView = accountTypeButton
            popOver.sourceRect = accountTypeButton.bounds
        }
        present(alert, animated: true)
    }
}

