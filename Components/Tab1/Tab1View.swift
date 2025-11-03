import SwiftUI

struct Tab1View: View {
    @StateObject private var viewModel = Tab1ViewModel()

    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]
    
    var body: some View {
        ZStack {
            Color("bg").ignoresSafeArea()

            if viewModel.isLoading {
                ProgressView()
            } else if viewModel.animals.isEmpty {
                VStack {
                    Image(.animalLabel)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 60.fitH)
                        .padding(.top, 40.fitH)
                    Button(action: {
                        Router.shared.pushSwiftUIView(CreateAnimalView(viewModel:      CreateAnimalViewModel()))
                    }) {
                        Image("noAnimals")
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: 280.fitW)
                            .padding()
                    }
                    Spacer()
                }
            } else {
                VStack {
                    Image(.animalLabel)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 60.fitH)
                        .padding(.top, 40.fitH)
                    ZStack {
                        VStack {
                            ScrollView {
                                LazyVGrid(columns: columns, spacing: 14.fitH) {
                                    ForEach(viewModel.animals, id: \.id) { animal in
                                        AnimalCardView(animal: animal)
                                    }
                                }
                                .padding(.horizontal, 16)
                                .padding(.vertical, 12)
                            }
                            
                            Spacer()
                            
                            Button(action: {
                                Router.shared.pushSwiftUIView(CreateAnimalView(viewModel: CreateAnimalViewModel()))
                            }) {
                                Image(.plusButton)
                                    .resizable()
                                    .frame(width: 52.fitH, height: 52.fitH)
                                    .padding(.bottom, 80.fitH)
                            }
                        }
                    }
                }
            }
        }
        .onAppear {
            viewModel.load()
        }
        .task {
            viewModel.load()
        }
    }
}

private struct AnimalCardView: View {
    let animal: AnimalSnapshot

    var body: some View {
        let columns: CGFloat = 2
        let horizontalPadding: CGFloat = 16.fitW
        let interItemSpacing: CGFloat = 12.fitW
        let totalWidth = UIScreen.main.bounds.width
        let cardWidth = (totalWidth - horizontalPadding * 2 - interItemSpacing) / columns
        let cardHeight: CGFloat = 200.fitH
        
        Button(action: {
            Router.shared.pushSwiftUIView(InfoAnimalView(viewModel: InfoAnimalViewModel(animalId: animal.id)))
        }) {
            VStack(alignment: .leading, spacing: 8.fitH) {
                HStack {
                    Image("\(animal.category.rawValue)-small")
                        .resizable()
                        .frame(width: 20.fitH, height: 20.fitH)
                    Text(animal.category.rawValue)
                        .font(.system(size: 12.fitH, weight: .regular))
                        .foregroundColor(.black)
                }
                .padding(.horizontal, 8.fitW)
                .padding(.vertical, 4.fitH)
                .overlay(
                    RoundedRectangle(cornerRadius: 12.fitH, style: .continuous)
                        .stroke(Color.black, lineWidth: 1.5)
                )
                .clipShape(RoundedRectangle(cornerRadius: 12.fitH, style: .continuous))
                
                Text(animal.name)
                    .font(.system(size: 20.fitH, weight: .heavy))
                    .foregroundColor(.black)
                
                if let data = animal.photoData, let uiImage = UIImage(data: data) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .frame(width: 150.fitW, height: 100.fitH)
                } else {
                    Image(.empty)
                        .resizable()
                        .frame(width: 150.fitW, height: 100.fitH)
                }
                Spacer()
            }
            .padding(12.fitW)
            .background(Color(.white))
            .clipShape(RoundedRectangle(cornerRadius: 21.fitH, style: .continuous))
            .frame(width: cardWidth, height: cardHeight)
        }
    }
}
