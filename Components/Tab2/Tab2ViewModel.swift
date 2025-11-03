import Foundation
import Combine
import RealmSwift

class Tab2ViewModel: ObservableObject {
    @Published private(set) var cares: [CareSnapshot] = []
    @Published private(set) var isLoading: Bool = false

    func load() {
        isLoading = true
        self.cares = []

        do {
            let realm = try Realm()
            let results = realm.objects(CareModel.self).sorted(byKeyPath: "date", ascending: false)
            self.cares = results.map { CareSnapshot(from: $0) }
            self.isLoading = false
        } catch {
            self.cares = []
            self.isLoading = false
            print("Tab2ViewModel: failed to open Realm — \(error)")
        }
    }

    func refresh() {
        load()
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
    
    func careModel(for care: CareSnapshot) -> CareModel? {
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
}
