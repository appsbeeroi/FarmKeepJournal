import Combine
import Foundation
import RealmSwift

class CreateCareViewModel: ObservableObject {
    @Published var category: AnimalCategory? {
        didSet { fetchAnimalsForCategory() }
    }
    @Published var animals: [AnimalSnapshot] = []
    @Published var selectedAnimalId: UUID?
    @Published var title: String = ""
    @Published var date: Date = Date()
    @Published var selectedCareCategory: CareCategory? = nil
    @Published var notes: String = ""

    @Published private(set) var canComplete: Bool = false

    private var cancellables = Set<AnyCancellable>()
    private var existingCare: CareModel? 

    init(care: CareModel? = nil) {
        if let care = care {
            self.existingCare = care
            self.selectedAnimalId = care.animalId
            self.title = care.title
            self.date = care.date
            self.selectedCareCategory = care.category
            self.notes = care.notes
            do {
                let realm = try Realm()
                if let animal = realm.object(ofType: AnimalModel.self, forPrimaryKey: care.animalId) {
                    self.category = animal.category
                }
            } catch {
                print("Failed to fetch animal for care during init: \(error)")
            }
        }

        Publishers.CombineLatest4($selectedAnimalId, $title, $selectedCareCategory, $notes)
            .map { animalId, title, careCategory, notes in
                animalId != nil &&
                !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
                careCategory != nil &&
                !notes.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            }
            .assign(to: &$canComplete)
    }

    func selectCareCategory(_ category: CareCategory) {
        selectedCareCategory = category
    }

    func setCategory(_ category: AnimalCategory) {
        self.category = category
        self.selectedAnimalId = nil
    }

    func selectAnimal(_ animal: AnimalSnapshot) {
        selectedAnimalId = animal.id
    }

    private func fetchAnimalsForCategory() {
        guard let category = category else {
            animals = []
            return
        }
        do {
            let realm = try Realm()
            let results = realm.objects(AnimalModel.self)
                .filter("category == %@", category.rawValue)
            self.animals = results.map { AnimalSnapshot(from: $0) }
        } catch {
            self.animals = []
            print("Failed to fetch animals for category: \(error)")
        }
    }

    func save() {
        let realm = try! Realm()
        if let care = existingCare, let persistedCare = realm.object(ofType: CareModel.self, forPrimaryKey: care.id) {
            try? realm.write {
                persistedCare.animalId = selectedAnimalId!
                persistedCare.title = title
                persistedCare.date = date
                persistedCare.category = selectedCareCategory!
                persistedCare.notes = notes
            }
        } else {
            let newCare = CareModel()
            newCare.animalId = selectedAnimalId!
            newCare.title = title
            newCare.date = date
            newCare.category = selectedCareCategory!
            newCare.notes = notes
            try? realm.write {
                realm.add(newCare)
            }
            self.existingCare = newCare
        }
    }
}
