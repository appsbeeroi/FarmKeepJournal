import Foundation
import Combine
import RealmSwift


final class Tab1ViewModel: ObservableObject {
    @Published private(set) var animals: [AnimalSnapshot] = []
    @Published private(set) var isLoading: Bool = false

    func load() {
        isLoading = true
        self.animals = []
        
        do {
            let realm = try Realm()
            let results = realm.objects(AnimalModel.self).sorted(byKeyPath: "name", ascending: true)
            self.animals = results.map { AnimalSnapshot(from: $0) }
            self.isLoading = false
        } catch {
            self.animals = []
            self.isLoading = false
            print("Tab1ViewModel: failed to open Realm — \(error)")
        }
    }

    func refresh() {
        load()
    }
}
