import UIKit

class AccountsListViewController: UIViewController, UITableViewDataSource{
    
    let accountTableView = UITableView()
    let accountManger = AccountManger()
    let cellRef = AccountTableViewCell()
    
    private let addButton : UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("+", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.titleColor(for: .highlighted)
        button.tintColor = .white
        button.backgroundColor = .systemOrange
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        print("Account List view is loaded")
        
        title = "Accounts"
        view.backgroundColor = .systemBackground
        
        setupTableView()
        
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
            accountTableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            
            accountTableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            accountTableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            accountTableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
        
        accountTableView.dataSource = self
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return accountManger.accounts.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell{
//        let cell = UITableViewCell(style: .default, reuseIdentifier: nil)
        
//        cell.textLabel?.text = accountManger.accounts[indexPath.row] // -> this is limited here cell can contain multiple values to display
        return cellRef.createCell(accountManger.accounts[indexPath.row]!)
    }
}
