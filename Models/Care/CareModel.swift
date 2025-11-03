import Foundation
import RealmSwift

class CareModel: Object {
    @Persisted(primaryKey: true) var id: UUID = UUID()
    @Persisted var animalId: UUID
    @Persisted var title: String
    @Persisted var date: Date
    @Persisted var category: CareCategory
    @Persisted var notes: String
}

enum CareCategory: String, CaseIterable, PersistableEnum, Hashable {
    case feeding
    case milking
    case cleaning
}
