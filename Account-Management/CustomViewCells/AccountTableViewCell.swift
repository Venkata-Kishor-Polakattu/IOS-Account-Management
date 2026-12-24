import UIKit

class AccountTableViewCell: UITableViewCell {

    static let reuseIdentifier = "AccountCell"

    let holderName = UILabel()
    let accountType = UILabel()
    let accountNumber = UILabel()
    let balance = UILabel()
    let viewButton = UIButton(type: .system)
    var onViewDetails: (() -> Void)?

    private let row1 = UIStackView()
    private let row2 = UIStackView()
    private let verticalColumn = UIStackView()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        setupUI()
    }

    required init?(coder: NSCoder) { //UITableViewCell supports 2 initialization approaches. above one is programmatic initialization and this one is Storyboard initialization through NSCoder. the parent requires the coder initializer
        fatalError("init(coder:) has not been implemented") // fatalErro means we intentionally don't support storyboard/XIB initialization in this class
    }

    private func setupUI() {

        
        [holderName, accountType, accountNumber, balance].forEach {
            $0.font = .systemFont(ofSize: 16, weight: .medium)
        }

        
        viewButton.setTitle("View Details", for: .normal)
        viewButton.addTarget(self, action: #selector(viewDetailsTapped), for: .touchUpInside)

        
        row1.axis = .horizontal
        row1.spacing = 12
        row1.alignment = .center
        row1.distribution = .fill

        row1.addArrangedSubview(holderName)
        row1.addArrangedSubview(accountType)

        
        row2.axis = .horizontal
        row2.spacing = 12
        row2.alignment = .center
        row2.distribution = .fill

        row2.addArrangedSubview(accountNumber)
        row2.addArrangedSubview(balance)

        
        verticalColumn.axis = .vertical
        verticalColumn.spacing = 8
        verticalColumn.alignment = .fill

        verticalColumn.addArrangedSubview(row1)
        verticalColumn.addArrangedSubview(row2)
        verticalColumn.addArrangedSubview(viewButton)

        
        verticalColumn.translatesAutoresizingMaskIntoConstraints = false

        contentView.addSubview(verticalColumn)

        NSLayoutConstraint.activate([
            verticalColumn.topAnchor.constraint(
                equalTo: contentView.topAnchor,
                constant: 12
            ),
            verticalColumn.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: 16
            ),
            verticalColumn.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -16
            ),
            verticalColumn.bottomAnchor.constraint(
                equalTo: contentView.bottomAnchor,
                constant: -12
            )
        ])
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        onViewDetails = nil
    }
    
    @objc private func viewDetailsTapped() {
        onViewDetails?()
    }

    func configure(with account: AccountModel) {

        holderName.text = account.accountHolder

        accountType.text = account.accountType

        accountNumber.text = String(account.accountNumber)

        balance.text = String(account.balance)
    }
}
