import UIKit
import SnapKit


final class RecordsViewController: UIViewController {
    
    private let recordsManager = RecordsManager()
    
    private lazy var tableView: UITableView = {
        let tableView = UITableView()
        tableView.register(RecordsTableViewCell.self,forCellReuseIdentifier: RecordsTableViewCell.identifier)
        tableView.backgroundColor = .black
        return tableView
    }()
    
    private var array: [String] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        title = "Records"
        navigationItem.largeTitleDisplayMode = .never
        array = recordsManager.load()
        array.sort { first, second in
            timeInSeconds(from: first) > timeInSeconds(from: second)
        }
        tableView.dataSource = self
        tableView.delegate = self
        tableView.reloadData()
        
        view.addSubview(tableView)
        tableView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
}

extension RecordsViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        array.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: RecordsTableViewCell.identifier,
            for: indexPath
        ) as? RecordsTableViewCell else {
            return UITableViewCell()
        }
        
        let record = array[indexPath.row]
        cell.configure(with: record)
        
        return cell
    }
    
    private func timeInSeconds(from record: String) -> Int {
        
        guard let timePart = record.components(separatedBy: " - ").last else {
            return 0
        }
        
        let components = timePart.components(separatedBy: ":")
        guard components.count == 3 else { return 0 }
        
        let hours = Int(components[0]) ?? 0
        let minutes = Int(components[1]) ?? 0
        let seconds = Int(components[2]) ?? 0
        
        return hours * 3600 + minutes * 60 + seconds
    }
}
