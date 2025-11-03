import SwiftUI

struct InfoHealthView: View {
    @ObservedObject var viewModel: InfoHealthViewModel
    
    var body: some View {
        ZStack {
            Color.bg.ignoresSafeArea()
            
            VStack {
                DeletableNavBar(deleteAction: {
                    viewModel.deleteHealthModel(for: viewModel.health)
                    Router.shared.popViewController()
                }, editAction: {
                    Router.shared.pushSwiftUIView(CreateHealthView(viewModel: CreateHealthViewModel(health: viewModel.healthModel(for: viewModel.health))))
                })
                
                ScrollView {
                    ZStack {
                        Color.white
                            .frame(width: 150.fitW, height: 150.fitH)
                            .cornerRadius(16.fitH)
                        VStack {
                            Image(viewModel.health.condition.rawValue)
                            
                            Text(viewModel.health.condition.rawValue)
                                .font(.system(size: 20.fitH, weight: .bold))
                        }
                    }
                    .padding(.top)
                    
                    VStack(alignment: .leading) {
                        Text(viewModel.health.date.formatted(date: .abbreviated, time: .omitted))
                            .foregroundColor(.white)
                            .font(.system(size: 25, weight: .heavy))
                        
                        Text("Comment")
                            .font(.system(size: 17.fitH, weight: .regular))
                            .foregroundColor(.gray)
                            .padding(.top)
                        Text(viewModel.health.comment)
                            .foregroundColor(.white)
                            .font(.system(size: 17.fitH, weight: .semibold))
                            .padding(.top, 4.fitH)
                        
                        InfoAnimalCardSmallView(animal: viewModel.animalSnapshot(for: viewModel.health)!)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.leading, 16.fitW)
                }
            }
        }
    }
}

