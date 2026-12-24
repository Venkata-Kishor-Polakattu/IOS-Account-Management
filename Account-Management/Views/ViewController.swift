import UIKit
internal import CoreData

class ViewController: UIViewController {
    
    let accountManager = AccountManger.shared

    let holderNameField = UITextField()
    let balanceField = UITextField()
    let accountTypeButton = UIButton(type: .system)
    let submitButton = UIButton()
    var isEditOperation = false
    
    var existingAccount : Account? = nil
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Account Management"
        view.backgroundColor = .systemGroupedBackground
        
        setupUI()
        setupConstraints()
        applyFormState()
        setupActions()
    }
    
    func setupUI(){
        holderNameField.translatesAutoresizingMaskIntoConstraints = false
        holderNameField.borderStyle = .roundedRect
        holderNameField.font = .systemFont(ofSize: 16)
        holderNameField.autocapitalizationType = .words
        view.addSubview(holderNameField)
        
        
        
        balanceField.translatesAutoresizingMaskIntoConstraints = false
        balanceField.borderStyle = .roundedRect
        balanceField.font = .systemFont(ofSize: 16)
        balanceField.keyboardType = .decimalPad
        view.addSubview(balanceField)
        
        
        accountTypeButton.translatesAutoresizingMaskIntoConstraints = false
        accountTypeButton.semanticContentAttribute = .forceRightToLeft
        accountTypeButton.setTitleColor(.darkGray, for: .normal)
        accountTypeButton.backgroundColor = .systemGray4
        accountTypeButton.layer.cornerRadius = 8
        accountTypeButton.setImage(UIImage(systemName: "chevron.up"), for: .normal)
        view.addSubview(accountTypeButton)
        
        
        submitButton.translatesAutoresizingMaskIntoConstraints = false
        submitButton.backgroundColor = .systemBlue
        submitButton.layer.cornerRadius = 15
        submitButton.isEnabled = false
        submitButton.alpha = 0.5
        view.addSubview(submitButton)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        applyFormState()
    }
    
    func resetAccountType(){
        accountTypeButton.setTitle("Select Account Type ", for: .normal)
    }
    
    private func applyFormState(){
        if isEditOperation {
            submitButton.setTitle("Update", for: .normal)
            holderNameField.text = existingAccount?.holderName
            balanceField.text = existingAccount.map { String($0.balance)} ?? ""
            accountTypeButton.setTitle(existingAccount?.accountType, for: .normal)
        } else {
            holderNameField.placeholder = "Enter Account Holder name"
            balanceField.placeholder = "Enter Amount"
            resetAccountType()
            submitButton.setTitle("Submit", for: .normal)
        }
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
        
        holderNameField.addTarget(self, action: #selector(textFieldDidChange), for: .editingChanged)
        balanceField.addTarget(self, action: #selector(textFieldDidChange), for: .editingChanged)
    }
    
    @objc func textFieldDidChange() {
        validateForm()
    }
    
    private func validateForm() {
        let name = holderNameField.text?.trimmed ?? ""
        let balanceText = balanceField.text?.trimmed ?? ""
        let selectedType = accountTypeButton.currentTitle?.trimmed ?? ""
        
        guard !name.isEmpty,
              let balance = Float(balanceText),
              !selectedType.contains("Select Account Type")  else {
            submitButton.isEnabled = false
            submitButton.alpha = 0.5
            return
        }
        
        if isEditOperation, let existing = existingAccount {
            let hasChanges = existing.holderName?.trimmed != name || existing.balance != balance || existing.accountType != selectedType
            if hasChanges {
                submitButton.alpha = 1.0
            }
            submitButton.isEnabled = hasChanges
            return
        }
        submitButton.isEnabled = true
        submitButton.alpha = 1.0
    }
    
    @objc func submitAccount(){
        print("Submit Button is clicked")
        let holderName = holderNameField.text ?? ""
            let accountType = AccountType(
                rawValue: accountTypeButton.currentTitle ?? ""
            ) ?? .CURRENT

            let balance = Float(balanceField.text ?? "") ?? 0

        
        do {
            if isEditOperation {
    
                try accountManager.editAccount(account: existingAccount!, holderName: holderName, balance: balance, accountType: accountType)
                
                if let detailsVC = navigationController?.viewControllers.first(where: { $0 is AccountDetailsViewController}) as? AccountDetailsViewController{
                    do {
                        try detailsVC.updateAccountDetails(existingAccount?.accountNumber ?? 0)
                    }catch BankError.accountNotFound{
                        present(MyUtils.showAlert(message: BankError.accountNotFound.errorDiscription, type: .error), animated: true)
                    }catch{
                        present(MyUtils.showAlert(message: "Unexpected Error", type: .error), animated: true)
                    }
                }
                
                self.navigationController?.popViewController(animated: true)
            }else {
                try accountManager.addAccount(holderName: holderName, balance: balance, accountType: accountType)
            }
            //showAlert(message: "Account \(isEditOperation ? "Updated" : "Added") successfully", type: .success)
            present(MyUtils.showAlert(message: "Account \(isEditOperation ? "Updated" : "Added") successfully", type: .success), animated: true)
            assignDefaultValues()
        
        }catch let error as AccountValidationError{
            present(MyUtils.showAlert(message: error.errorDiscription ?? "", type: .warning), animated: true)
        
        }catch let error as BankError{
            present(MyUtils.showAlert(message: error.errorDiscription, type: .warning), animated: true)
        
        }catch {
            present(MyUtils.showAlert(message: "Something went wrong", type: .error), animated: true)
        }
        isEditOperation = false
    }
    
    func assignDefaultValues(){
        holderNameField.text = ""
        balanceField.text = ""
        resetAccountType()
    }
    
    func showAlert(message: String, type: NotificationType) {

        let alert = UIAlertController(
            title: nil,
            message: nil,
            preferredStyle: .alert
        )

        let color: UIColor

        switch type {
        case .success:
            color = .systemGreen
        case .error:
            color = .systemRed
        case .warning:
            color = .systemOrange
        case .info:
            color = .systemBlue
        }

        let attributedTitle = NSAttributedString(
            string: type == .success ? "Success" :
                   type == .error ? "Error" :
                   type == .warning ? "Warning" : "Information",
            attributes: [
                .foregroundColor: color,
                .font: UIFont.boldSystemFont(ofSize: 18)
            ]
        )

        let attributedMessage = NSAttributedString(
            string: message,
            attributes: [
                .foregroundColor: UIColor.label,
                .font: UIFont.systemFont(ofSize: 14)
            ]
        )

        alert.setValue(attributedTitle, forKey: "attributedTitle")
        alert.setValue(attributedMessage, forKey: "attributedMessage")

        alert.addAction(UIAlertAction(title: "OK", style: .default))

        present(alert, animated: true)
    }
    
    @objc func showAccountTypes(){
        let alert = UIAlertController(title: "Select Account Type", message: nil, preferredStyle: .actionSheet)
        
        let accountTypes = ["SAVINGS","CURRENT"]
        for type in accountTypes{
            let action = UIAlertAction(title: type, style: .default){_ in
                self.accountTypeButton.setTitle(type, for: .normal)
                self.validateForm()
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

