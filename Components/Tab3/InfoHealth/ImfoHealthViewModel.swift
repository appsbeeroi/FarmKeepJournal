import Combine
import RealmSwift
import Foundation

class InfoHealthViewModel: ObservableObject {
    var health: HealthSnapshot
    
    init(health: HealthModel) {
        self.health = HealthSnapshot(from: health)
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
    
    func deleteHealthModel(for health: HealthSnapshot) {
        do {
            let realm = try Realm()
            if let model = realm.object(ofType: HealthModel.self, forPrimaryKey: health.id) {
                try realm.write {
                    realm.delete(model)
                }
            }
        } catch {
            print("InfoHealthViewModel: failed to delete HealthModel — \(error)")
        }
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
