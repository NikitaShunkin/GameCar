import Foundation
import UIKit

enum Keys: String {
    case text
    case imageName
}

final class SaveLoadManager {
    private let defaults = UserDefaults.standard
    
    
    func save(_ text: String) {
        defaults.set(text, forKey: Keys.text.rawValue)
        
    }
    
    func load(for key: Keys) -> String? {
        return defaults.string(forKey: key.rawValue)
        
    }
    
    func save(image: UIImage) -> String? {
        guard let directory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else { return nil }
        
        let filename = UUID().uuidString
        let fileURL = directory.appendingPathComponent(filename)
        
        guard let data = image.jpegData(compressionQuality: 1.0) else { return nil }
        
        do {
            try data.write(to: fileURL)
            return filename
        } catch let error {
            print(error.localizedDescription )
            return nil
        }
    }
    
    func loadImage(name: String) -> UIImage? {
        
        guard let directory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else { return nil }
        let fileURL = directory.appendingPathComponent(name)
        
        return UIImage(contentsOfFile: fileURL.path)
    }
    
    func saveImageName(_ name: String) {
        defaults.set(name, forKey: Keys.imageName.rawValue)
        }
        
    func loadImageName() -> String? {
            return defaults.string(forKey: Keys.imageName.rawValue)
        }
}
