import Foundation

struct AnimalSnapshot: Identifiable {
    let id: UUID
    let name: String
    let category: AnimalCategory
    let spacies: String
    let age: Int
    let gender: Gender
    let photoData: Data?
    
    init(from model: AnimalModel) {
        self.id = model.id
        self.name = model.name
        self.category = model.category
        self.spacies = model.spacies
        self.age = model.age
        self.gender = model.gender
        self.photoData = model.photoData
    }
}
