import Foundation
import RealmSwift

class HealthModel: Object {
    @Persisted(primaryKey: true) var id: UUID = UUID()
    @Persisted var animalId: UUID
    @Persisted var date: Date
    @Persisted var condition: Condition
    @Persisted var comment: String
    
    @Persisted var veterenarRemindDate: Date?
    @Persisted var veterenarRemindEventType: String?
    @Persisted var veterenarRemindComment: String?
}

enum Condition: String, PersistableEnum, CaseIterable, Hashable {
    case normal
    case treatment
    case rest
}
