import SwiftUI

struct InfoAnimalView: View {
    @ObservedObject var viewModel: InfoAnimalViewModel

    var body: some View {
        ZStack {
            Color.bg.ignoresSafeArea()
            
            VStack(alignment: .leading) {
                DeletableNavBar(
                    deleteAction: {
                        viewModel.deleteAnimal()
                        Router.shared.popViewController()
                    },
                    editAction: {
                        let tmp = viewModel.animal
                        let animalModel = AnimalModel()
                        animalModel.id = tmp.id
                        animalModel.name = tmp.name
                        animalModel.category = tmp.category
                        animalModel.spacies = tmp.spacies
                        animalModel.age = tmp.age
                        animalModel.gender = tmp.gender
                        animalModel.photoData = tmp.photoData
                        Router.shared.pushSwiftUIView(CreateAnimalView(viewModel: CreateAnimalViewModel(animal: animalModel)))
                    }
                )
                
                ScrollView {
                    HStack {
                        Text(viewModel.animal.name)
                            .font(.system(size: 35.fitH, weight: .heavy))
                            .foregroundColor(.white)
                            .padding(.leading, 16.fitW)
                        Spacer()
                    }
                    
                    HStack {
                        Spacer()
                        if let data = viewModel.animal.photoData, let uiImage = UIImage(data: data) {
                            Image(uiImage: uiImage)
                                .resizable()
                                .scaledToFit()
                                .padding(.horizontal, 16.fitW)
                        } else {
                            Image(.empty)
                                .resizable()
                                .scaledToFit()
                                .padding(.horizontal, 16.fitW)
                        }
                        Spacer()
                    }
                    
                    VStack(alignment: .leading, spacing: 8.fitH) {
                        Text("Category")
                            .font(.system(size: 16.fitH, weight: .regular))
                            .foregroundColor(.gray)
                        
                        HStack {
                            ZStack {
                                Color.white
                                    .frame(width: 120.fitW, height: 60.fitH)
                                    .cornerRadius(12.fitH)
                                HStack {
                                    Image("\(viewModel.animal.category.rawValue)-small")
                                        .resizable()
                                        .frame(width: 40.fitH, height: 40.fitH)
                                    Text(viewModel.animal.category.rawValue)
                                }
                            }
                            Spacer()
                        }
                    }
                    .padding(.leading, 16.fitW)
                    .padding(.top)
                    
                    VStack(alignment: .leading, spacing: 0) {
                        Text("Species")
                            .font(.system(size: 16.fitH, weight: .regular))
                            .foregroundColor(.gray)
                        HStack {
                            Text(viewModel.animal.spacies)
                                .font(.system(size: 17.fitH, weight: .semibold))
                                .foregroundColor(.white)
                            Spacer()
                        }
                    }
                    .padding(.leading, 16.fitW)
                    .padding(.top)
                    
                    VStack(alignment: .leading, spacing: 0) {
                        Text("Age")
                            .font(.system(size: 16.fitH, weight: .regular))
                            .foregroundColor(.gray)
                        HStack {
                            Text(String(viewModel.animal.age))
                                .font(.system(size: 17.fitH, weight: .semibold))
                                .foregroundColor(.white)
                            Spacer()
                        }
                    }
                    .padding(.leading, 16.fitW)
                    .padding(.top)
                    
                    VStack(alignment: .leading, spacing: 0) {
                        Text("Gender")
                            .font(.system(size: 16.fitH, weight: .regular))
                            .foregroundColor(.gray)
                        HStack {
                            Text(viewModel.animal.gender.rawValue)
                                .font(.system(size: 17.fitH, weight: .semibold))
                                .foregroundColor(.white)
                            Spacer()
                        }
                    }
                    .padding(.leading, 16.fitW)
                    .padding(.top)
                    
                    Spacer()
                }
            }
        }
    }
}
