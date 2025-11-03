import Combine
import Foundation
import SwiftData
import RealmSwift

class CreateAnimalViewModel: ObservableObject {
    @Published var id: UUID? = nil
    @Published var name: String = ""
    @Published var category: AnimalCategory = .cow
    @Published var species: String = ""
    @Published var age: Int = 0
    @Published var gender: Gender = .male
    @Published var photoData: Data? = nil

    @Published private(set) var canComplete: Bool = false
    private var cancellables = Set<AnyCancellable>()

    init(animal: AnimalModel? = nil) {
        if let animal = animal {
            self.id = animal.id
            self.name = animal.name
            self.category = animal.category
            self.species = animal.spacies
            self.age = animal.age
            self.gender = animal.gender
            self.photoData = animal.photoData
        }

        Publishers.CombineLatest4($name, $species, $age, $gender)
            .map { name, species, age, gender in
                !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
                !species.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
                age >= 0
            }
            .assign(to: &$canComplete)
    }

    func setCategory(_ category: AnimalCategory) {
        self.category = category
    }

    func save() {
        let realm = try! Realm()
        if let id = self.id,
           let animal = realm.objects(AnimalModel.self).filter("id == %@", id).first {
            try? realm.write {
                animal.name = self.name
                animal.category = self.category
                animal.spacies = self.species
                animal.age = self.age
                animal.gender = self.gender
                animal.photoData = self.photoData
            }
        } else {
            let newAnimal = AnimalModel()
            newAnimal.name = self.name
            newAnimal.category = self.category
            newAnimal.spacies = self.species
            newAnimal.age = self.age
            newAnimal.gender = self.gender
            newAnimal.photoData = self.photoData
            try? realm.write {
                realm.add(newAnimal)
            }
            self.id = newAnimal.id
        }
    }
}
