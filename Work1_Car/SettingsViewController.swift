import UIKit
import SnapKit
import Kingfisher

class SettingsViewController: UIViewController {

    private let label = UILabel()
    private let buttonOne = UIButton(type: .system)
    private let buttonTwo = UIButton(type: .system)
    private let buttonThree = UIButton(type: .system)
    let textField = UITextField()
    private let imageView = UIImageView()

    let saveLoadManager = SaveLoadManager()
    
    private let profileImages = ["user1", "user2", "user3"]
    private var currentImageIndex = 0

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black

        textField.placeholder = "Enter text"
        textField.textColor = .black
        textField.borderStyle = .roundedRect
        view.addSubview(textField)

        label.text = "Write your Nickname"
        label.textAlignment = .center
        label.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        label.textColor = .white
        view.addSubview(label)

        buttonOne.setTitle("Save", for: .normal)
        buttonOne.backgroundColor = .systemGray
        buttonOne.setTitleColor(.white, for: .normal)
        buttonOne.layer.cornerRadius = 8
        buttonOne.addTarget(self, action: #selector(firstButtonPressed), for: .touchUpInside)
        view.addSubview(buttonOne)

        buttonTwo.setTitle("Load", for: .normal)
        buttonTwo.backgroundColor = .systemGray
        buttonTwo.setTitleColor(.white, for: .normal)
        buttonTwo.layer.cornerRadius = 8
        buttonTwo.addTarget(self, action: #selector(secondButtonPressed), for: .touchUpInside)
        view.addSubview(buttonTwo)

        buttonThree.setTitle("Profile Image", for: .normal)
        buttonThree.backgroundColor = .systemGray
        buttonThree.setTitleColor(.white, for: .normal)
        buttonThree.layer.cornerRadius = 8
        buttonThree.addTarget(self, action: #selector(thirdButtonPressed), for: .touchUpInside)
        view.addSubview(buttonThree)

        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        view.addSubview(imageView)

        textField.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(20)
            make.left.right.equalToSuperview().inset(20)
            make.height.equalTo(40)
        }

        label.snp.makeConstraints { make in
            make.top.equalTo(textField.snp.bottom).offset(20)
            make.left.right.equalToSuperview().inset(50)
            make.height.equalTo(40)
        }

        imageView.snp.makeConstraints { make in
            make.top.equalTo(label.snp.bottom).offset(20)
            make.centerX.equalToSuperview()
            make.width.height.equalTo(120)
        }

        buttonOne.snp.makeConstraints { make in
            make.top.equalTo(imageView.snp.bottom).offset(30)
            make.left.right.equalToSuperview().inset(50)
            make.height.equalTo(50)
        }

        buttonTwo.snp.makeConstraints { make in
            make.top.equalTo(buttonOne.snp.bottom).offset(20)
            make.left.right.height.equalTo(buttonOne)
        }

        buttonThree.snp.makeConstraints { make in
            make.top.equalTo(buttonTwo.snp.bottom).offset(20)
            make.left.right.height.equalTo(buttonOne)
        }
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)

        if let savedText = saveLoadManager.load(for: .text) {
            label.text = savedText
            textField.text = savedText
        }

        if let savedImageName = saveLoadManager.loadImageName(),
           let image = saveLoadManager.loadImage(name: savedImageName) {
            imageView.image = image
        }
    }

    @objc func firstButtonPressed() {
        let text = textField.text ?? ""
        saveLoadManager.save(text)
        label.text = text
        
        if let image = imageView.image,
           let imageName = saveLoadManager.save(image: image) {
            saveLoadManager.saveImageName(imageName)
        }
    }
        
    @objc func secondButtonPressed() {
        if let text = saveLoadManager.load(for: .text) {
            label.text = text
            textField.text = text
        }
        
        if let savedImageName = saveLoadManager.loadImageName(),
           let image = saveLoadManager.loadImage(name: savedImageName) {
            imageView.image = image
        }
    }

    @objc func thirdButtonPressed() {
        currentImageIndex += 1
        if currentImageIndex >= profileImages.count {
            currentImageIndex = 0
        }
        
        let imageName = profileImages[currentImageIndex]
        guard let image = UIImage(named: imageName) else { return }
        imageView.image = image
    }
}
