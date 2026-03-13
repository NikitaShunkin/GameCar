import Foundation

enum RecordsKeys: String {
    case records
}

final class RecordsManager {
    
    private let defaults = UserDefaults.standard
    
    func save(_ time: String) {
        var records = load()
        records.append(time)
        defaults.set(records, forKey: RecordsKeys.records.rawValue)
    }
    
    func load() -> [String] {
        return defaults.stringArray(forKey: RecordsKeys.records.rawValue) ?? []
    }
}
