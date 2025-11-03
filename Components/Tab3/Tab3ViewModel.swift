import Foundation
import RealmSwift
import Combine

class Tab3ViewModel: ObservableObject {
    @Published private(set) var healths: [HealthSnapshot] = []
    @Published private(set) var isLoading: Bool = false

    func load() {
        isLoading = true
        self.healths = []
        do {
            let realm = try Realm()
            let results = realm.objects(HealthModel.self).sorted(byKeyPath: "date", ascending: false)
            self.healths = results.map { HealthSnapshot(from: $0) }
            self.isLoading = false
        } catch {
            self.healths = []
            self.isLoading = false
            print("Tab3ViewModel: failed to open Realm — \(error)")
        }
    }
    
    func animalSnapshot(for health: HealthSnapshot) -> AnimalSnapshot? {
        do {
            let realm = try Realm()
            if let animal = realm.object(ofType: AnimalModel.self, forPrimaryKey: health.animalId) {
                return AnimalSnapshot(from: animal)
            }
        } catch {
            print("Tab3ViewModel: failed to fetch AnimalModel — \(error)")
        }
        return nil
    }
    
    func healthModel(for health: HealthSnapshot) -> HealthModel? {
        do {
            let realm = try Realm()
            if let model = realm.object(ofType: HealthModel.self, forPrimaryKey: health.id) {
                return model
            }
        } catch {
            print("Tab3ViewModel: failed to fetch HealthModel — \(error)")
        }
        return nil
    }
}
