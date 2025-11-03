import Foundation
import RealmSwift

final class AnimalModel: Object {
    @Persisted(primaryKey: true) var id: UUID = UUID()
    @Persisted var name: String
    @Persisted var category: AnimalCategory
    @Persisted var spacies: String
    @Persisted var age: Int
    @Persisted var gender: Gender
    @Persisted var photoData: Data?
}

enum AnimalCategory: String, PersistableEnum, CaseIterable, Hashable {
    case cow
    case goat
    case pig
    case sheep
    case bird
}

enum Gender: String, PersistableEnum, CaseIterable {
    case male
    case femail
}
