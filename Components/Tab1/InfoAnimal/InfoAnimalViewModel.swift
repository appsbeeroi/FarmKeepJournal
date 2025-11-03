import Combine
import Foundation
import RealmSwift

class InfoAnimalViewModel: ObservableObject {
    @Published var animal: AnimalModel

    init(animalId: UUID) {
        let realm = try! Realm()
        guard let object = realm.object(ofType: AnimalModel.self, forPrimaryKey: animalId) else {
            fatalError("AnimalModel not found")
        }
        self.animal = object
    }

    func deleteAnimal() {
        do {
            let realm = try Realm()
            if let object = realm.object(ofType: AnimalModel.self, forPrimaryKey: animal.id) {
                try realm.write {
                    realm.delete(object)
                }
            }
        } catch {
            print("Failed to delete animal: \(error)")
        }
    }
}
