import Combine
import RealmSwift
import Foundation

class CreateHealthViewModel: ObservableObject {
    @Published var category: AnimalCategory? {
        didSet { fetchAnimalsForCategory() }
    }
    @Published var selectedAnimalId: UUID?
    @Published var animals: [AnimalSnapshot] = []
    @Published var date: Date = Date()
    @Published var selectedHealthCategory: Condition = .normal
    @Published var comment: String = ""
    
    @Published var optionalDate: Date = Date()
    @Published var eventType: String = ""
    @Published var optionalComment: String = ""
    
    @Published private(set) var canComplete: Bool = false

    private var cancellables = Set<AnyCancellable>()
    private var existingHealth: HealthModel?

    init(health: HealthModel? = nil) {
        if let health = health {
            self.existingHealth = health
            self.selectedAnimalId = health.animalId
            self.date = health.date
            self.selectedHealthCategory = health.condition
            self.comment = health.comment
            self.optionalDate = health.veterenarRemindDate ?? Date()
            self.eventType = health.veterenarRemindEventType ?? ""
            self.optionalComment = health.veterenarRemindComment ?? ""
            do {
                let realm = try Realm()
                if let animal = realm.object(ofType: AnimalModel.self, forPrimaryKey: health.animalId) {
                    self.category = animal.category
                }
            } catch {
                print("Failed to fetch animal for health during init: \(error)")
            }
        }
        
        Publishers.CombineLatest3($selectedAnimalId, $selectedHealthCategory, $comment)
            .map { animalId, healthCategory, comment in
                animalId != nil &&
                !comment.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            }
            .assign(to: &$canComplete)
    }
    
    func setCategory(_ category: AnimalCategory) {
        self.category = category
        self.selectedAnimalId = nil
    }
    
    func selectHealthCategory(_ category: Condition) {
        selectedHealthCategory = category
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
    
    func selectAnimal(_ animal: AnimalSnapshot) {
        selectedAnimalId = animal.id
    }
    
    func save() {
        let realm = try! Realm()
        if let health = existingHealth,
           let persistedHealth = realm.object(ofType: HealthModel.self, forPrimaryKey: health.id) {
            try? realm.write {
                persistedHealth.animalId = selectedAnimalId!
                persistedHealth.date = date
                persistedHealth.condition = selectedHealthCategory
                persistedHealth.comment = comment
                persistedHealth.veterenarRemindDate = optionalDate
                persistedHealth.veterenarRemindEventType = eventType
                persistedHealth.veterenarRemindComment = optionalComment
            }
        } else {
            let newHealth = HealthModel()
            newHealth.animalId = selectedAnimalId!
            newHealth.date = date
            newHealth.condition = selectedHealthCategory
            newHealth.comment = comment
            newHealth.veterenarRemindDate = optionalDate
            newHealth.veterenarRemindEventType = eventType
            newHealth.veterenarRemindComment = optionalComment
            try? realm.write {
                realm.add(newHealth)
            }
            self.existingHealth = newHealth
        }
    }
}
