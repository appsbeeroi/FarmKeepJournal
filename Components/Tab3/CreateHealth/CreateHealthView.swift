import SwiftUI

struct CreateHealthView: View {
    @ObservedObject var viewModel: CreateHealthViewModel
    @State var isDoneActive: Bool = false
    
    var body: some View {
        ZStack {
            Color.bg.ignoresSafeArea()
            
            VStack(alignment: .leading) {
                NavBar(title: "Record state", isDoneActive: $isDoneActive, doneAction: {
                    viewModel.save()
                    Router.shared.goRoot()
                })
                
                ScrollView {
                    CategoryHealthPickerView(viewModel: viewModel)
                        .padding(.horizontal, 16.fitW)
                    
                    HealthAnimalSelectionScrollView(viewModel: viewModel)
                        .padding(.horizontal, 16.fitW)
                    
                    
                    HealthDateInputView(viewModel: viewModel)
                    
                    HealthCategorySelectionScrollView(viewModel: viewModel)
                    
                    HStack {
                        Text("Comment")
                            .font(.system(size: 17.fitH, weight: .regular))
                            .foregroundColor(.gray)
                            .padding(.leading, 16.fitW)
                            .padding(.top)
                            .padding(.bottom)
                     Spacer()
                    }
                    TextField("Write here...", text: $viewModel.comment)
                        .padding(.horizontal, 12.fitW)
                        .padding(.vertical, 10.fitH)
                        .background(Color(.systemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 15.fitH, style: .continuous))
                        .font(.system(size: 16.fitH))
                        .autocapitalization(.words)
                        .disableAutocorrection(true)
                        .padding(.horizontal, 16.fitW)
                    
                    HStack {
                        Text("Veterinary Reminders (option)")
                            .foregroundColor(.white)
                            .font(.system(size: 20.fitH, weight: .semibold))
                     Spacer()
                    }
                    .padding(.horizontal, 16.fitW)
                    .padding(.top)
                    
                    ZStack {
                        Color.appBlue
                            .cornerRadius(10.fitH)
                            .padding(.horizontal, 16.fitH)
                        
                        VStack(alignment: .leading) {
                            OptinalHealthDateInputView(viewModel: viewModel)
                                .padding()
                            
                            Text("Event Type")
                                .font(.system(size: 17.fitH, weight: .regular))
                                .foregroundColor(.gray)
                                .padding(.leading, 32.fitW)
                            TextField("Write here...", text: $viewModel.eventType)
                                .padding(.horizontal, 12.fitW)
                                .padding(.vertical, 10.fitH)
                                .background(Color(.systemBackground))
                                .clipShape(RoundedRectangle(cornerRadius: 15.fitH, style: .continuous))
                                .font(.system(size: 16.fitH))
                                .autocapitalization(.words)
                                .disableAutocorrection(true)
                                .padding(.horizontal, 32.fitW)
                            
                            Text("Comment")
                                .font(.system(size: 17.fitH, weight: .regular))
                                .foregroundColor(.gray)
                                .padding(.leading, 32.fitW)
                            TextField("Write here...", text: $viewModel.optionalComment)
                                .padding(.horizontal, 12.fitW)
                                .padding(.vertical, 10.fitH)
                                .background(Color(.systemBackground))
                                .clipShape(RoundedRectangle(cornerRadius: 15.fitH, style: .continuous))
                                .font(.system(size: 16.fitH))
                                .autocapitalization(.words)
                                .disableAutocorrection(true)
                                .padding(.horizontal, 32.fitW)
                                .padding(.bottom)
                        }
                    }
                }
            }
        }
        .onReceive(viewModel.$canComplete) { value in
            isDoneActive = value
        }
    }
}

#Preview {
    CreateHealthView(viewModel: CreateHealthViewModel())
}

struct HealthCategorySelectionScrollView: View {
    @ObservedObject var viewModel: CreateHealthViewModel
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack(spacing: 3.fitW) {
                ForEach(Condition.allCases, id: \.self) { cat in
                    HealthCategoryCardSmallView(
                        category: cat,
                        isSelected: viewModel.selectedHealthCategory == cat
                    ) {
                        viewModel.selectHealthCategory(cat)
                    }
                }
                Spacer()
            }
            .padding(.horizontal, 16.fitW)
            .padding(.top)
        }
    }
}

struct HealthCategoryCardSmallView: View {
    let category: Condition
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        let cardWidth = 110.fitW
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

struct HealthDateInputView: View {
    @ObservedObject var viewModel: CreateHealthViewModel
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

struct OptinalHealthDateInputView: View {
    @ObservedObject var viewModel: CreateHealthViewModel
    @State private var showDatePicker = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Button(action: {
                showDatePicker = true
            }) {
                HStack {
                    Text(viewModel.optionalDate.formatted(date: .long, time: .omitted) ?? "No Date")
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
                        selection: $viewModel.optionalDate,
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

struct CategoryHealthPickerView: View {
    @ObservedObject var viewModel: CreateHealthViewModel
    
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

struct HealthAnimalSelectionScrollView: View {
    @ObservedObject var viewModel: CreateHealthViewModel
    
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
