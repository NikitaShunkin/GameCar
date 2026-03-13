import UIKit
import SnapKit
import AVFoundation

class GameViewController: UIViewController {
    
    private let grass1 = UIImageView(image: UIImage(named: "grass"))
    private let grass2 = UIImageView(image: UIImage(named: "grass"))
    
    private let road1 = UIImageView(image: UIImage(named: "road"))
    private let road2 = UIImageView(image: UIImage(named: "road"))
    
    private let car = UIImageView(image: UIImage(named: "carforroad"))
    
    private let roadSpeed: CGFloat = 5
    private var displayLink: CADisplayLink?
    
    private var grass1Top: Constraint?
    private var grass2Top: Constraint?
    private var road1Top: Constraint?
    private var road2Top: Constraint?
    private var roadItem1CenterX: Constraint?
    private var roadItem2CenterX: Constraint?
    
    private let leftButton = UIButton(type: .system)
    private let rightButton = UIButton(type: .system)
    
    private var carOffsetX: CGFloat = 0
    private let carMoveSpeed: CGFloat = 5
    private let carMoveLimit: CGFloat = 120
    private var moveDirection: CGFloat = 0
    
    private let roaditem1 = UIImageView()
    private let roaditem2 = UIImageView()
    
    private var roaditem1Top: Constraint?
    private var roaditem2Top: Constraint?
    
    private var gameStopped = false
    
    private let gameOverLabel = UILabel()
    
    private var gameStartTime: CFTimeInterval = 0
    private var elapsedTime: CFTimeInterval = 0
    
    private let timerLabel = UILabel()
    
    private var player: AVAudioPlayer?
    
    private let recordsManager = RecordsManager()
    private let saveLoadManager = SaveLoadManager()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        grass1.contentMode = .scaleAspectFill
        grass2.contentMode = .scaleAspectFill
        car.contentMode = .scaleAspectFit
        
        setupGrass()
        setupRoad()
        setupCar()
        setupRoadItems()
        setupMoveButtons()
        setupGameOverText()
        setupTimerLabel()
        startAnimation()
        playAudio()
    }
    
    private func setupGrass() {
        view.addSubview(grass1)
        grass1.snp.makeConstraints { make in
            grass1Top = make.top.equalToSuperview().constraint
            make.leading.trailing.equalToSuperview()
            make.height.equalTo(view)
        }
        
        view.addSubview(grass2)
        grass2.snp.makeConstraints { make in
            grass2Top = make.top.equalToSuperview().offset(-view.bounds.height).constraint
            make.leading.trailing.equalToSuperview()
            make.height.equalTo(view)
        }
    }
    
    private func setupRoad() {
        view.addSubview(road1)
        road1.snp.makeConstraints { make in
            road1Top = make.top.equalToSuperview().constraint
            make.leading.trailing.equalToSuperview().inset(40)
            make.height.equalTo(view)
        }
        
        view.addSubview(road2)
        road2.snp.makeConstraints { make in
            road2Top = make.top.equalToSuperview().offset(-view.bounds.height).constraint
            make.leading.trailing.equalToSuperview().inset(40)
            make.height.equalTo(view)
        }
    }
    
    private func setupCar() {
        view.addSubview(car)
        car.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.bottom.equalToSuperview().inset(80)
            make.width.height.equalTo(250)
        }
    }
    
    private func randomRoadX() -> CGFloat {
        let roadWidth = view.bounds.width - 80
        let maxOffset = roadWidth / 2 - 60
        return CGFloat.random(in: -maxOffset...maxOffset)
    }
    
    private func setupRoadItems() {
        let HatchFirst = Bool.random()
        
        roaditem1.image = UIImage(named: HatchFirst ? "hatch" : "tire")
        roaditem2.image = UIImage(named: HatchFirst ? "tire" : "hatch")
        
        roaditem1.contentMode = .scaleAspectFit
        roaditem2.contentMode = .scaleAspectFit
        
        view.addSubview(roaditem1)
        view.addSubview(roaditem2)
        
        roaditem1.snp.makeConstraints { make in
            roaditem1Top = make.top.equalToSuperview().offset(-300).constraint
            roadItem1CenterX = make.centerX.equalToSuperview().offset(randomRoadX()).constraint
            make.width.height.equalTo(120)
        }
        
        roaditem2.snp.makeConstraints { make in
            roaditem2Top = make.top.equalToSuperview().offset(-900).constraint
            roadItem2CenterX = make.centerX.equalToSuperview().offset(randomRoadX()).constraint
            make.width.height.equalTo(120)
        }
    }
    
    private func setupMoveButtons() {
        let leftImage = UIImage(systemName: "chevron.left.circle.fill")?.withRenderingMode(.alwaysTemplate)
        let rightImage = UIImage(systemName: "chevron.right.circle.fill")?.withRenderingMode(.alwaysTemplate)
        
        leftButton.setImage(leftImage, for: .normal)
        leftButton.tintColor = .white
        leftButton.backgroundColor = UIColor.black.withAlphaComponent(0.6)
        leftButton.layer.cornerRadius = 40
        leftButton.clipsToBounds = true
        
        rightButton.setImage(rightImage, for: .normal)
        rightButton.tintColor = .white
        rightButton.backgroundColor = UIColor.black.withAlphaComponent(0.6)
        rightButton.layer.cornerRadius = 40
        rightButton.clipsToBounds = true
        
        leftButton.addTarget(self, action: #selector(startMovingLeft), for: .touchDown)
        rightButton.addTarget(self, action: #selector(startMovingRight), for: .touchDown)
        
        leftButton.addTarget(self, action: #selector(stopMoving), for: [.touchUpInside, .touchUpOutside])
        rightButton.addTarget(self, action: #selector(stopMoving), for: [.touchUpInside, .touchUpOutside])
        
        view.addSubview(leftButton)
        view.addSubview(rightButton)
        
        leftButton.snp.makeConstraints { make in
            make.bottom.equalToSuperview().inset(20)
            make.leading.equalToSuperview().offset(30)
            make.width.height.equalTo(80)
        }
        
        rightButton.snp.makeConstraints { make in
            make.bottom.equalToSuperview().inset(20)
            make.trailing.equalToSuperview().inset(30)
            make.width.height.equalTo(80)
        }
    }
    
    @objc private func startMovingLeft() { moveDirection = -1 }
    @objc private func startMovingRight() { moveDirection = 1 }
    @objc private func stopMoving() { moveDirection = 0 }
    
    private func startAnimation() {
        gameStartTime = CACurrentMediaTime()
        displayLink = CADisplayLink(target: self, selector: #selector(moveScene))
        displayLink?.add(to: .main, forMode: .default)
    }
    
    @objc private func moveScene() {
        guard !gameStopped else { return }
        
        elapsedTime = CACurrentMediaTime() - gameStartTime
        timerLabel.text = formattedTime(elapsedTime)
        
        grass1Top?.update(offset: (grass1Top?.layoutConstraints.first?.constant ?? 0) + roadSpeed)
        grass2Top?.update(offset: (grass2Top?.layoutConstraints.first?.constant ?? 0) + roadSpeed)
        
        road1Top?.update(offset: (road1Top?.layoutConstraints.first?.constant ?? 0) + roadSpeed)
        road2Top?.update(offset: (road2Top?.layoutConstraints.first?.constant ?? 0) + roadSpeed)
        
        roaditem1Top?.update(offset: (roaditem1Top?.layoutConstraints.first?.constant ?? 0) + roadSpeed)
        roaditem2Top?.update(offset: (roaditem2Top?.layoutConstraints.first?.constant ?? 0) + roadSpeed)
        
        carOffsetX += moveDirection * carMoveSpeed
        carOffsetX = min(max(carOffsetX, -carMoveLimit), carMoveLimit)
        car.transform = CGAffineTransform(translationX: carOffsetX, y: 0)
        
        view.layoutIfNeeded()
        
        if let g1 = grass1Top, let g2 = grass2Top {
            if (g1.layoutConstraints.first?.constant ?? 0) >= view.bounds.height {
                g1.update(offset: (g2.layoutConstraints.first?.constant ?? 0) - view.bounds.height)
            }
            if (g2.layoutConstraints.first?.constant ?? 0) >= view.bounds.height {
                g2.update(offset: (g1.layoutConstraints.first?.constant ?? 0) - view.bounds.height)
            }
        }
        
        if let r1 = road1Top, let r2 = road2Top {
            if (r1.layoutConstraints.first?.constant ?? 0) >= view.bounds.height {
                r1.update(offset: (r2.layoutConstraints.first?.constant ?? 0) - view.bounds.height)
            }
            if (r2.layoutConstraints.first?.constant ?? 0) >= view.bounds.height {
                r2.update(offset: (r1.layoutConstraints.first?.constant ?? 0) - view.bounds.height)
            }
        }
        
        if let ri1 = roaditem1Top, let ri2 = roaditem2Top {
            if (ri1.layoutConstraints.first?.constant ?? 0) > view.bounds.height {
                ri1.update(offset: -300)
                roadItem1CenterX?.update(offset: randomRoadX())
            }
            if (ri2.layoutConstraints.first?.constant ?? 0) > view.bounds.height {
                ri2.update(offset: -900)
                roadItem2CenterX?.update(offset: randomRoadX())
            }
        }
        
        checkItemCrash()
    }
    
    private func formattedTime(_ time: CFTimeInterval) -> String {
        let totalSeconds = Int(time)
        let hours = totalSeconds / 3600
        let minutes = (totalSeconds % 3600) / 60
        let seconds = totalSeconds % 60
        return String(format: "%02d:%02d:%02d", hours, minutes, seconds)
    }
    
    private func reducedFrame(of view: UIView, inset: CGFloat) -> CGRect {
        return view.frame.insetBy(dx: inset, dy: inset)
    }
    
    private func checkItemCrash() {
        let carHitBox = reducedFrame(of: car, inset: 50)
        let item1HitBox = reducedFrame(of: roaditem1, inset: 50)
        let item2HitBox = reducedFrame(of: roaditem2, inset: 50)
        
        if carHitBox.intersects(item1HitBox) || carHitBox.intersects(item2HitBox) {
            stopGame()
        }
    }
    
    private func setupGameOverText() {
        gameOverLabel.text = "GAME OVER"
        gameOverLabel.textColor = .red
        gameOverLabel.font = .boldSystemFont(ofSize: 44)
        gameOverLabel.textAlignment = .center
        gameOverLabel.isHidden = true
        gameOverLabel.alpha = 0
        
        view.addSubview(gameOverLabel)
        gameOverLabel.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }
    }
    
    private func stopGame() {
        gameStopped = true
        displayLink?.invalidate()
        
        let finalTime = formattedTime(elapsedTime)
        let nickname = saveLoadManager.load(for: .text) ?? "Unknown"
        let recordText = "\(nickname) - \(finalTime)"
        recordsManager.save(recordText)
        
        gameOverLabel.isHidden = false
        UIView.animate(withDuration: 0.5) {
            self.gameOverLabel.alpha = 1
        }
    }
    
    private func setupTimerLabel() {
        timerLabel.text = "00:00:00"
        timerLabel.textColor = .white
        timerLabel.font = .monospacedDigitSystemFont(ofSize: 22, weight: .bold)
        timerLabel.textAlignment = .right
        
        view.addSubview(timerLabel)
        timerLabel.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(12)
            make.trailing.equalToSuperview().inset(16)
        }
    }
    
    private func playAudio() {
        guard let url = Bundle.main.url(forResource: "Street_Crush_Music", withExtension: "mp3") else { return }
        
        try? AVAudioSession.sharedInstance().setCategory(.playback)
        try? AVAudioSession.sharedInstance().setActive(true)
        
        player = try? AVAudioPlayer(contentsOf: url)
        player?.play()
        player?.numberOfLoops = -1
    }
    
    deinit {
        displayLink?.invalidate()
        player?.stop()
    }
}
