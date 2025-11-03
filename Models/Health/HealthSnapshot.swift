import Foundation

struct HealthSnapshot: Identifiable, Hashable {
    let id: UUID
    let animalId: UUID
    let date: Date
    let condition: Condition
    let comment: String

    let veterenarRemindDate: Date?
    let veterenarRemindEventType: String?
    let veterenarRemindComment: String?

    init(from model: HealthModel) {
        self.id = model.id
        self.animalId = model.animalId
        self.date = model.date
        self.condition = model.condition
        self.comment = model.comment
        self.veterenarRemindDate = model.veterenarRemindDate
        self.veterenarRemindEventType = model.veterenarRemindEventType
        self.veterenarRemindComment = model.veterenarRemindComment
    }
}
