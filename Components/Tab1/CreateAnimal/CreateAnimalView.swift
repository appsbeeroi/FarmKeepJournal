import SwiftUI
import Combine

struct CreateAnimalView: View {
    @State var isDoneActive: Bool = false
    @ObservedObject var viewModel: CreateAnimalViewModel
    @FocusState var isFocused: Bool

    var body: some View {
        ZStack {
            Color.bg.ignoresSafeArea()
            VStack {
                NavBar(title: "Add Animal", isDoneActive: $isDoneActive, doneAction: {
                    viewModel.save()
                    Router.shared.goRoot()
                })
                ScrollView {
                    PhotoPickerButton(viewModel: viewModel)
                    VStack(alignment: .leading) {
                        Text("Name")
                            .foregroundColor(.gray)
                            .font(.system(size: 17.fitH, weight: .regular))
                        TextField("Write here...", text: $viewModel.name)
                            .padding(.horizontal, 12.fitW)
                            .padding(.vertical, 10.fitH)
                            .background(Color(.systemBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 15.fitH, style: .continuous))
                            .font(.system(size: 16.fitH))
                            .autocapitalization(.words)
                            .disableAutocorrection(true)
                            .focused($isFocused)
                    }
                    .padding(.horizontal, 16.fitW)
                    .padding(.top, 16.fitH)

                    VStack(alignment: .leading) {
                        Text("Category")
                            .foregroundColor(.gray)
                            .font(.system(size: 17.fitH, weight: .regular))
                        CategoryPickerView(viewModel: viewModel)
                    }
                    .padding(.horizontal, 16.fitW)
                    .padding(.top, 8.fitH)

                    VStack(alignment: .leading) {
                        Text("Species")
                            .foregroundColor(.gray)
                            .font(.system(size: 17.fitH, weight: .regular))
                        TextField("Write here...", text: $viewModel.species)
                            .padding(.horizontal, 12.fitW)
                            .padding(.vertical, 10.fitH)
                            .background(Color(.systemBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 15.fitH, style: .continuous))
                            .font(.system(size: 16.fitH))
                            .autocapitalization(.words)
                            .disableAutocorrection(true)
                    }
                    .padding(.horizontal, 16.fitW)
                    .padding(.top, 16.fitH)

                    VStack(alignment: .leading) {
                        Text("Age")
                            .foregroundColor(.gray)
                            .font(.system(size: 17.fitH, weight: .regular))
                        TextField("Write here...", text: Binding(
                            get: { String(viewModel.age) },
                            set: { newValue in
                                let filtered = newValue.filter { $0.isNumber }
                                if let v = Int(filtered) {
                                    viewModel.age = v
                                } else {
                                    viewModel.age = 0
                                }
                            }
                        ))
                        .padding(.horizontal, 12.fitW)
                        .padding(.vertical, 10.fitH)
                        .background(Color(.systemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 15.fitH, style: .continuous))
                        .font(.system(size: 16.fitH))
                        .autocapitalization(.words)
                        .disableAutocorrection(true)
                        .keyboardType(.numberPad)
                        .focused($isFocused)
                        .toolbar {
                            ToolbarItem(placement: .keyboard) {
                                Button {
                                    isFocused = false
                                } label: {
                                    Text("Done")
                                }
                                .frame(maxWidth: .infinity, alignment: .trailing)
                            }
                        }
                    }
                    .padding(.horizontal, 16.fitW)
                    .padding(.top, 16.fitH)

                    VStack(alignment: .leading) {
                        Text("Gender")
                            .foregroundColor(.gray)
                            .font(.system(size: 17.fitH, weight: .regular))
                        GenderPickerView(viewModel: viewModel)
                            .frame(height: 44.fitH)
                    }
                    .padding(.horizontal, 16.fitW)
                }
            }
        }
        .onReceive(viewModel.$canComplete) { isComplete in
            isDoneActive = isComplete
        }
    }
}

struct PhotoPickerButton: View {
    @ObservedObject var viewModel: CreateAnimalViewModel
    @State private var showImagePicker = false

    var body: some View {
        Button(action: {
            showImagePicker = true
        }) {
            Group {
                if let data = viewModel.photoData, let uiImage = UIImage(data: data) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFit()
                } else {
                    Image(.empty)
                        .resizable()
                        .scaledToFit()
                }
            }
            .frame(width: 140.fitW)
            .padding(.top)
        }
        .sheet(isPresented: $showImagePicker) {
            ImagePicker(imageData: $viewModel.photoData)
        }
    }
}

struct ImagePicker: UIViewControllerRepresentable {
    @Binding var imageData: Data?

    func makeCoordinator() -> Coordinator {
        return Coordinator(self)
    }

    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.delegate = context.coordinator
        picker.allowsEditing = false
        picker.sourceType = .photoLibrary
        return picker
    }

    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}

    class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
        let parent: ImagePicker

        init(_ parent: ImagePicker) {
            self.parent = parent
        }

        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            picker.dismiss(animated: true)
            if let image = info[.originalImage] as? UIImage,
               let data = image.jpegData(compressionQuality: 0.9) {
                parent.imageData = data
            }
        }

        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            picker.dismiss(animated: true)
        }
    }
}

struct GenderPickerView: View {
    @ObservedObject var viewModel: CreateAnimalViewModel

    var body: some View {
        ZStack {
            let cornerRadius = 20.fitH

            RoundedRectangle(cornerRadius: cornerRadius)
                .fill(Color.white)

            GeometryReader { geo in
                let count = CGFloat(Gender.allCases.count)
                let segmentWidth = geo.size.width / max(1, count)
                let pickerHeight = geo.size.height
                let indicatorHeight = max(0, pickerHeight - 8.fitH)
                let indicatorWidth = max(0, segmentWidth - 12.fitW)
                let selectedIndex = CGFloat(Gender.allCases.firstIndex(of: viewModel.gender) ?? 0)

                RoundedRectangle(cornerRadius: cornerRadius)
                    .fill(Color.orange)
                    .frame(width: indicatorWidth, height: indicatorHeight)
                    .position(x: (segmentWidth * selectedIndex) + segmentWidth / 2, y: pickerHeight / 2)
                    .animation(.spring(response: 0.25, dampingFraction: 0.8), value: viewModel.gender)

                HStack(spacing: 0) {
                    ForEach(Gender.allCases, id: \.self) { g in
                        Button {
                            viewModel.gender = g
                        } label: {
                            Text(g.rawValue.capitalized)
                                .font(.system(size: 16.fitH, weight: .medium))
                                .foregroundColor(viewModel.gender == g ? .white : .primary)
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                                .contentShape(Rectangle())
                        }
                    }
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
        }
    }
}

struct CategoryPickerView: View {
    @ObservedObject var viewModel: CreateAnimalViewModel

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
