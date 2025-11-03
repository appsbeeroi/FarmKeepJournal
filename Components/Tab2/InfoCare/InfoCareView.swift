import SwiftUI

struct InfoCareView: View {
    @ObservedObject var viewModel: InfoCareViewModel
    
    var body: some View {
        ZStack {
            Color.bg.ignoresSafeArea()
            VStack {
                DeletableNavBar(deleteAction: {
                    viewModel.deleteCareModel()
                    Router.shared.popViewController()
                }, editAction: {
                    Router.shared.pushSwiftUIView(CreateCareView(viewModel: CreateCareViewModel(care: viewModel.careModel())))
                })
                
                ScrollView {
                    ZStack {
                        Color.white
                            .frame(width: 150.fitW, height: 150.fitH)
                            .cornerRadius(16.fitH)
                        VStack {
                            Image(viewModel.care.category.rawValue)
                            
                            Text(viewModel.care.category.rawValue)
                                .font(.system(size: 20.fitH, weight: .bold))
                        }
                    }
                    .padding(.top)
                    
                    VStack(alignment: .leading) {
                        HStack {
                            Text(viewModel.care.title)
                                .font(.system(size: 35.fitH, weight: .heavy))
                                .foregroundColor(.white)
                            Spacer()
                        }
                        
                        HStack {
                            Text(viewModel.care.date.formatted(date: .abbreviated, time: .omitted))
                                .font(.system(size: 25.fitH, weight: .heavy))
                                .foregroundColor(.white)
                            Spacer()
                        }
                        .padding(.top, 4.fitH)
                        
                        
                        Text("Notes")
                            .font(.system(size: 17.fitH, weight: .regular))
                            .foregroundColor(.gray)
                            .padding(.top)
                        Text(viewModel.care.notes)
                            .foregroundColor(.white)
                            .font(.system(size: 17.fitH, weight: .semibold))
                            .padding(.top, 4.fitH)
                        
                        Text("Animal")
                            .font(.system(size: 17.fitH, weight: .regular))
                            .foregroundColor(.gray)
                            .padding(.top)
                        
                        InfoAnimalCardSmallView(animal: viewModel.animalSnapshot(for: viewModel.care)!)
                    }
                    .padding(.horizontal, 16.fitW)
                }
            }
        }
    }
}

struct InfoAnimalCardSmallView: View {
    let animal: AnimalSnapshot
    
    var body: some View {
        let columns: CGFloat = 2
        let horizontalPadding: CGFloat = 16.fitW
        let interItemSpacing: CGFloat = 12.fitW
        let totalWidth = UIScreen.main.bounds.width
        let cardWidth = (totalWidth - horizontalPadding * 2 - interItemSpacing) / columns
        let cardHeight: CGFloat = 160.fitH
        
        
        VStack(alignment: .leading, spacing: 0.fitH) {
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
                    .frame(width: 150.fitW, height: 70.fitH)
            } else {
                Image(.empty)
                    .resizable()
                    .frame(width: 150.fitW, height: 70.fitH)
            }
            Spacer()
        }
        .padding(12.fitW)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 21.fitH, style: .continuous))
        .frame(width: cardWidth, height: cardHeight)
        
    }
}
