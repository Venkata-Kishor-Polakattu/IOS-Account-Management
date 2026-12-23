import UIKit

class AccountsListViewController: UIViewController, UITableViewDataSource{
    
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
        view.backgroundColor = .systemBackground
        
        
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
        
        accountTableView.register(AccountTableViewCell.self, forCellReuseIdentifier: AccountTableViewCell.reuseIdentifier)
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return accountManager.accounts.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell{
        
        let cell = tableView.dequeueReusableCell(withIdentifier: AccountTableViewCell.reuseIdentifier, for: indexPath) as! AccountTableViewCell
        
        let account = accountManager.accounts[indexPath.row]
        cell.configure(with: account)
        
        return cell
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        print("List appearing")
            print("Accounts available:", accountManager.accounts.count)
        accountTableView.reloadData()
    }
}
