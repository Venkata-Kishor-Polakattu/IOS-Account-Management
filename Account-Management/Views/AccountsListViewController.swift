import UIKit

class AccountsListViewController: UIViewController, UITableViewDataSource, UITableViewDelegate{
    
    let accountTableView = UITableView()
    let accountManager = AccountManger.shared
    let cellRef = AccountTableViewCell()
    
    private let addButton : UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("+", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.tintColor = .white
        button.backgroundColor = .systemOrange
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        print("Account List view is loaded")
        
        title = "Accounts"
        view.backgroundColor = .systemGroupedBackground
        
        
        setupAddButton()
        setupTableView()
    }
    
    private func setupAddButton() {
        view.addSubview(addButton)
        NSLayoutConstraint.activate([
            addButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 12),
            addButton.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16)
        ])
        addButton.addTarget(self, action: #selector(tapCreateAccount), for: .touchUpInside)
        
    }
    
    @objc func tapCreateAccount(){
        let addVC = ViewController()
        navigationController?.pushViewController(addVC, animated: true)
    }
    
    func setupTableView(){
        accountTableView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(accountTableView)
        
        NSLayoutConstraint.activate([
            accountTableView.topAnchor.constraint(equalTo: addButton.bottomAnchor, constant: 12),
            
            accountTableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            accountTableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            accountTableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
        
        accountTableView.dataSource = self
        accountTableView.delegate = self
        
        accountTableView.register(AccountTableViewCell.self, forCellReuseIdentifier: AccountTableViewCell.reuseIdentifier)
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return accountManager.accounts.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell{
        
        let cell = tableView.dequeueReusableCell(withIdentifier: AccountTableViewCell.reuseIdentifier, for: indexPath) as! AccountTableViewCell
        
        let account = accountManager.accounts[indexPath.row]
        cell.configure(with: account)
        
        cell.onViewDetails = {[weak self] in
            guard let self = self else {return}
            
            let detailsVC = AccountDetailsViewController()
            
            detailsVC.account = account
            self.navigationController?.pushViewController(detailsVC, animated: true)
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath){
        let selectedAccount = accountManager.accounts[indexPath.row]
        print("Selected account : \(selectedAccount.holderName)")
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        do {
            try accountManager.fetchAccounts()
        }catch {
            present(MyUtils.showAlert(message: "Error while fetching Accounts", type: .error),animated: true)
        }
        print("List appearing")
            print("Accounts available:", accountManager.accounts.count)
        accountTableView.reloadData()
    }
}
