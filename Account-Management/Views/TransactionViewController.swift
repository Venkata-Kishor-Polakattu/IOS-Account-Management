import UIKit

class TransactionViewController: UIViewController {
    let isDeposit : Bool
    let accountNumber : Int64
    
    init(isDeposit: Bool, accountNumber: Int64) {
        self.accountNumber = accountNumber
        self.isDeposit = isDeposit
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    let accountNumberField = UITextField()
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
        accountNumberField.text = String(accountNumber)
        accountNumberField.translatesAutoresizingMaskIntoConstraints = false
        accountNumberField.layer.cornerRadius = 8
        accountNumberField.borderStyle = .roundedRect
        accountNumberField.font = .systemFont(ofSize: 16)
        view.addSubview(accountNumberField)
        
        balanceField.placeholder = isDeposit ? "Enter Deposit Amount" : "Enter Withdrawal Amount"
        balanceField.font = .systemFont(ofSize: 16)
        balanceField.translatesAutoresizingMaskIntoConstraints = false
        balanceField.layer.cornerRadius = 8
        balanceField.borderStyle = .roundedRect
        balanceField.keyboardType = .numberPad
        view.addSubview(balanceField)
        
        
        withDrawOrDepositButton.setTitle(isDeposit ? "Deposit" : "Withdraw", for: .normal)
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
            accountNumberField.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor,constant: 20),
            accountNumberField.leadingAnchor.constraint(equalTo: view.leadingAnchor,constant: 20),
            accountNumberField.trailingAnchor.constraint(equalTo: view.trailingAnchor,constant: -20),
            accountNumberField.heightAnchor.constraint(equalToConstant: 45)
        ])
        
        
        NSLayoutConstraint.activate(([
            balanceField.topAnchor.constraint(equalTo: accountNumberField.bottomAnchor, constant: 20),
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
        
        withDrawOrDepositButton.addTarget(self, action: #selector(performOperation), for: .touchUpInside)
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
    
    @objc func performOperation(){
        if !isDeposit {
            present(MyUtils.showAlert(message: "Are Sure To Withdraw Money \(balanceField.text)", type: .info), animated: true)
            
        }else {
            present(MyUtils.showAlert(message: "Successfully Added Deposited Amount", type: .info), animated: true)
        }
        self.navigationController?.popViewController(animated: true)
    }
}
