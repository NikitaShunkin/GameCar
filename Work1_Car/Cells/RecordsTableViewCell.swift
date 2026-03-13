import UIKit
import SnapKit


final class RecordsTableViewCell: UITableViewCell {
    
    static var identifier: String { "\(Self.self)" }
    
    private let label: UILabel = {
        let label = UILabel()
        label.text = "Records"
        label.textColor = .white
        label.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        return label
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        configureUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func configureUI() {
        
        backgroundColor = .clear
        contentView.backgroundColor = .systemGray4   // серый фон ячейки
        contentView.layer.cornerRadius = 12
        contentView.clipsToBounds = true
            
        label.textColor = .black
        
        contentView.addSubview(label)
        label.snp.makeConstraints { make in
            make.left.equalToSuperview().offset(16)
            make.right.equalToSuperview().inset(16)
            make.centerY.equalToSuperview()
            make.top.equalToSuperview().offset(16)
            make.bottom.equalToSuperview().inset(16)
            
        }
    }
    
    func configure(with text: String) {
        label.text = text
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        label.text = nil
    }
}




