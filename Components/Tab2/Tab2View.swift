import SwiftUI

struct Tab2View: View {
    @StateObject var viewModel = Tab2ViewModel()
    @State var isDoneActive: Bool = false
    
    var body: some View {
        ZStack {
            Color("bg").ignoresSafeArea()
            VStack(spacing: 0) {
                Image(.tab2Label)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 30.fitH)
                    .padding(.top, 40.fitH)
                
                if viewModel.cares.isEmpty {
                    Button(action: {
                        Router.shared.pushSwiftUIView(CreateCareView(viewModel: CreateCareViewModel()))
                    }) {
                        Image(.tab2Empty)
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: 280.fitW)
                            .padding()
                    }
                    Spacer()
                } else {
                    CareGridScrollView(viewModel: viewModel)
                }
                Spacer()
            }
        }
        .onAppear {
            viewModel.load()
        }
    }
}

private struct CareGridScrollView: View {
    @ObservedObject var viewModel: Tab2ViewModel
    
    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]
    
    var body: some View {
        ZStack {
            VStack {
                ScrollView {
                    LazyVGrid(columns: columns, spacing: 20.fitH) {
                        ForEach(viewModel.cares, id: \.id) { care in
                            CareCardView(care: care, animal: viewModel.animalSnapshot(for: care), viewModel: viewModel)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 12)
                    .padding(.bottom, 12)
                }
                .padding(.top, 16)
                
                Spacer()
                
                Button(action: {
                    Router.shared.pushSwiftUIView(CreateCareView(viewModel: CreateCareViewModel()))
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

private struct CareCardView: View {
    let care: CareSnapshot
    let animal: AnimalSnapshot?
    var viewModel: Tab2ViewModel
    
    var body: some View {
        let columns: CGFloat = 2
        let horizontalPadding: CGFloat = 16.fitW
        let interItemSpacing: CGFloat = 12.fitW
        let totalWidth = UIScreen.main.bounds.width
        let cardWidth = (totalWidth - horizontalPadding * 2 - interItemSpacing) / columns
        let cardHeight: CGFloat = 120.fitH
        
        Button(action: {
            Router.shared.pushSwiftUIView(InfoCareView(viewModel: InfoCareViewModel(careModel: viewModel.careModel(for: care)!)))
        }) {
            VStack(alignment: .leading, spacing: 8.fitH) {
                HStack(alignment: .center, spacing: 8.fitW) {
                    Text(care.date.formatted(date: .abbreviated, time: .omitted))
                        .font(.system(size: 13.fitH, weight: .medium))
                        .foregroundColor(.black)
                    Spacer()
                    if let animal = animal,
                       let data = animal.photoData,
                       let uiImage = UIImage(data: data) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 36.fitH, height: 36.fitH)
                            .clipShape(Circle())
                    } else {
                        Image(.empty)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 36.fitH, height: 36.fitH)
                            .clipShape(Circle())
                    }
                }
                Text(care.title)
                    .font(.system(size: 16.fitH, weight: .semibold))
                    .foregroundColor(.black)
                    .lineLimit(1)
                HStack {
                    Spacer()
                    Image(care.category.rawValue)
                        .resizable()
                        .frame(width: 64.fitH, height: 64.fitH)
                    Spacer()
                }
                Spacer()
            }
            .padding(12.fitW)
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 14.fitH, style: .continuous))
            .frame(width: cardWidth, height: cardHeight)
            .padding(.top, 48.fitH)
        }
    }
}
