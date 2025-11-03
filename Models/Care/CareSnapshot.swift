import Foundation

struct CareSnapshot: Identifiable {
    let id: UUID
    let animalId: UUID
    let title: String
    let date: Date
    let category: CareCategory
    let notes: String

    init(from model: CareModel) {
        self.id = model.id
        self.animalId = model.animalId
        self.title = model.title
        self.date = model.date
        self.category = model.category
        self.notes = model.notes
    }
}
