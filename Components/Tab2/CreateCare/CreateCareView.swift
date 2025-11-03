import SwiftUI

struct CreateCareView: View {
    @ObservedObject var viewModel: CreateCareViewModel
    @State var isDoneActive: Bool = false
    
    var body: some View {
        ZStack {
            Color.bg.ignoresSafeArea()
            VStack(alignment: .leading, spacing: 0) {
                NavBar(title: "Add care entry", isDoneActive: $isDoneActive, doneAction: {
                    viewModel.save()
                    Router.shared.goRoot()
                })
                
                ScrollView(.vertical, showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 0) {
                        Text("Select animal")
                            .font(.system(size: 17.fitH, weight: .regular))
                            .foregroundColor(.gray)
                            .padding(.leading, 16.fitW)
                            .padding(.top)
                            .padding(.bottom)
                        
                        CategoryCarePickerView(viewModel: viewModel)
                            .padding(.horizontal, 16.fitW)
                        
                        AnimalSelectionScrollView(viewModel: viewModel)
                        
                        Text("Title")
                            .font(.system(size: 17.fitH, weight: .regular))
                            .foregroundColor(.gray)
                            .padding(.leading, 16.fitW)
                            .padding(.top)
                            .padding(.bottom)
                        TextField("Write here...", text: $viewModel.title)
                            .padding(.horizontal, 12.fitW)
                            .padding(.vertical, 10.fitH)
                            .background(Color(.systemBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 15.fitH, style: .continuous))
                            .font(.system(size: 16.fitH))
                            .autocapitalization(.words)
                            .disableAutocorrection(true)
                            .padding(.horizontal, 16.fitW)
                        
                        DateInputView(viewModel: viewModel)
                        
                        Text("Category")
                            .font(.system(size: 17.fitH, weight: .regular))
                            .foregroundColor(.gray)
                            .padding(.leading, 16.fitW)
                            .padding(.top)
                        CareCategorySelectionScrollView(viewModel: viewModel)
                        
                        Text("Notes")
                            .font(.system(size: 17.fitH, weight: .regular))
                            .foregroundColor(.gray)
                            .padding(.leading, 16.fitW)
                            .padding(.top)
                            .padding(.bottom)
                        TextField("Write here...", text: $viewModel.notes)
                            .padding(.horizontal, 12.fitW)
                            .padding(.vertical, 10.fitH)
                            .background(Color(.systemBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 15.fitH, style: .continuous))
                            .font(.system(size: 16.fitH))
                            .autocapitalization(.words)
                            .disableAutocorrection(true)
                            .padding(.horizontal, 16.fitW)
                        
                        Spacer()
                    }
                }
            }
        }
        .onReceive(viewModel.$canComplete) { value in
            isDoneActive = value
        }
    }
}

struct CareCategorySelectionScrollView: View {
    @ObservedObject var viewModel: CreateCareViewModel
    
    var body: some View {
        HStack(spacing: 12.fitW) {
            ForEach(CareCategory.allCases, id: \.self) { cat in
                CareCategoryCardSmallView(
                    category: cat,
                    isSelected: viewModel.selectedCareCategory == cat
                ) {
                    viewModel.selectCareCategory(cat)
                }
            }
        }
        .padding(.horizontal, 16.fitW)
        .padding(.top)
    }
}

struct CareCategoryCardSmallView: View {
    let category: CareCategory
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        let cardWidth = 90.fitW
        let cardHeight: CGFloat = 100.fitH
        
        Button(action: {
            onTap()
        }) {
            VStack(spacing: 12.fitH) {
                Image(category.rawValue)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 32.fitH, height: 32.fitH)
                Text(category.rawValue.capitalized)
                    .font(.system(size: 16.fitH, weight: .semibold))
                    .foregroundColor(.black)
            }
            .padding(12.fitW)
            .background(isSelected ? Color.yellow : Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 21.fitH, style: .continuous))
            .frame(width: cardWidth, height: cardHeight)
        }
    }
}

struct DateInputView: View {
    @ObservedObject var viewModel: CreateCareViewModel
    @State private var showDatePicker = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Date")
                .font(.system(size: 17.fitH, weight: .regular))
                .foregroundColor(.gray)
                .padding(.leading, 16.fitW)
                .padding(.top)
                .padding(.bottom)
            Button(action: {
                showDatePicker = true
            }) {
                HStack {
                    Text(viewModel.date.formatted(date: .long, time: .omitted))
                        .foregroundColor(.primary)
                    Spacer()
                    Image(systemName: "calendar")
                        .foregroundColor(.orange)
                }
                .padding(.horizontal, 12.fitW)
                .padding(.vertical, 10.fitH)
                .background(Color(.systemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 15.fitH, style: .continuous))
                .font(.system(size: 16.fitH))
            }
            .padding(.horizontal, 16.fitW)
            .sheet(isPresented: $showDatePicker) {
                VStack {
                    DatePicker(
                        "Select date",
                        selection: $viewModel.date,
                        displayedComponents: .date
                    )
                    .datePickerStyle(.graphical)
                    .labelsHidden()
                    .padding()
                    Button("Done") {
                        showDatePicker = false
                    }
                    .padding()
                }
                .presentationDetents([.medium, .large])
            }
        }
    }
}

struct AnimalSelectionScrollView: View {
    @ObservedObject var viewModel: CreateCareViewModel
    
    var body: some View {
        if let _ = viewModel.category {
            if viewModel.animals.isEmpty {
                Text("No animals in this category")
                    .foregroundColor(.gray)
                    .padding()
            } else {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12.fitW) {
                        ForEach(viewModel.animals, id: \.id) { animal in
                            AnimalCardSmallView(
                                animal: animal,
                                isSelected: viewModel.selectedAnimalId == animal.id
                            ) {
                                viewModel.selectAnimal(animal)
                            }
                        }
                    }
                    .padding(.horizontal, 16.fitW)
                }
                .padding(.top)
            }
        }
    }
}

struct AnimalCardSmallView: View {
    let animal: AnimalSnapshot
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        let columns: CGFloat = 2
        let horizontalPadding: CGFloat = 16.fitW
        let interItemSpacing: CGFloat = 12.fitW
        let totalWidth = UIScreen.main.bounds.width
        let cardWidth = (totalWidth - horizontalPadding * 2 - interItemSpacing) / columns
        let cardHeight: CGFloat = 160.fitH
        
        Button(action: {
            onTap()
        }) {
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
            .background(isSelected ? Color.yellow : Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 21.fitH, style: .continuous))
            .frame(width: cardWidth, height: cardHeight)
        }
    }
}

struct CategoryCarePickerView: View {
    @ObservedObject var viewModel: CreateCareViewModel
    
    var body: some View {
        HStack(spacing: 10.fitW) {
            ForEach(AnimalCategory.allCases, id: \.self) { cat in
                Button(action: {
                    viewModel.setCategory(cat)
                }) {
                    Image(viewModel.category == cat ? "\(cat.rawValue)-select" : "\(cat.rawValue)-deselect")
                        .resizable()
                }
            }
        }
        .frame(height: 68.fitH)
    }
}


#Preview {
    CreateCareView(viewModel: CreateCareViewModel())
}
