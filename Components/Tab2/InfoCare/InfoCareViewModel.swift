import Combine
import Foundation
import RealmSwift

class InfoCareViewModel: ObservableObject {
    var care: CareSnapshot
    
    init(careModel: CareModel) {
        self.care = CareSnapshot(from: careModel)
    }
    
    func careModel() -> CareModel? {
        let care = self.care
        do {
            let realm = try Realm()
            if let model = realm.object(ofType: CareModel.self, forPrimaryKey: care.id) {
                return model
            }
        } catch {
            print("Tab2ViewModel: failed to fetch CareModel — \(error)")
        }
        return nil
    }
    
    func animalSnapshot(for care: CareSnapshot) -> AnimalSnapshot? {
        do {
            let realm = try Realm()
            if let animal = realm.object(ofType: AnimalModel.self, forPrimaryKey: care.animalId) {
                return AnimalSnapshot(from: animal)
            }
        } catch {
            print("Tab2ViewModel: failed to fetch AnimalModel — \(error)")
        }
        return nil
    }
    
    func deleteCareModel() {
        let care = self.care
        do {
            let realm = try Realm()
            if let model = realm.object(ofType: CareModel.self, forPrimaryKey: care.id) {
                try realm.write {
                    realm.delete(model)
                }
            }
        } catch {
            print("InfoCareViewModel: failed to delete CareModel — \(error)")
        }
    }
}
