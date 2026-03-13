import UIKit
import SnapKit
import Kingfisher

class ViewController: UIViewController {
    
    let button1 = UIButton()
    let button2 = UIButton()
    let button3 = UIButton()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let label1 = UILabel()
        label1.text = "© 2025 MyHomeGameStudio"
        label1.font = UIFont(name: "Konstant", size: 100)
        label1.textColor = .systemGray
        
        
        setBackgroundImage(named: "car1")
        
        allButtons(button1, title: "START")
        allButtons(button2, title: "RECORDS")
        allButtons(button3,title: "SETTINGS")
        
        
        
        view.addSubview(button1)
        view.addSubview(button2)
        view.addSubview(button3)
        view.addSubview(label1)
        
        button1.addTarget(self, action: #selector(button1Pressed), for: .touchUpInside)
        button2.addTarget(self, action: #selector(button2Pressed), for: .touchUpInside)
        button3.addTarget(self, action: #selector(button3Pressed), for: .touchUpInside)
    
        button2.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.centerY.equalToSuperview().offset(-75)
            make.width.equalTo(250)
            make.height.equalTo(50)
        }
        
        button1.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.bottom.equalTo(button2.snp.top).offset(-20)
            make.size.equalTo(button2)
        }
        
        button3.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(button2.snp.bottom).offset(20)
            make.size.equalTo(button2)
        }
        
        label1.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom).offset(-5)
        }
    }
    
    func allButtons(_ buttons: UIButton,title: String) {
        buttons.setTitle(title, for: .normal)
        buttons.backgroundColor = .systemPurple
        buttons.tintColor = .white
        buttons.layer.cornerRadius = 15
        
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        let buttons = [button1, button2, button3]
        for button in buttons {
            button.dropShadow(radius: 8)
            button.addGradient()
        }
    }
    
    func setBackgroundImage(named: String) {
        let backgroundImage = UIImageView(image: UIImage(named: named))
        //backgroundImage.contentMode = .scaleAspectFill
        backgroundImage.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(backgroundImage)
        view.sendSubviewToBack(backgroundImage)
        backgroundImage.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
    
    @objc private func button1Pressed() {
        let controller = GameViewController()
        navigationController?.pushViewController(controller, animated: true)
        
    }
    
    @objc private func button2Pressed() {
        let controller = RecordsViewController()
        navigationController?.pushViewController(controller, animated: true)
        
    }
    @objc private func button3Pressed() {
        let controller = SettingsViewController()
        navigationController?.pushViewController(controller, animated: true)
        
    }
}
