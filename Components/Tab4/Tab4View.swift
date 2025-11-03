import SwiftUI
import RealmSwift

struct Tab4View: View {
    @StateObject private var viewModel = Tab4ViewModel()
    
    var body: some View {
        ZStack {
            Color("bg").ignoresSafeArea()
            
            VStack {
                Image(.settingsLabel)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 30.fitH)
                    .padding(.top, 40.fitH)
                
                VStack(spacing: 0) {
                    HStack {
                        Text("Notification")
                            .foregroundColor(.black)
                            .font(.system(size: 16.fitH, weight: .medium))
                        Spacer()
                        Toggle("", isOn: $viewModel.notificationsEnabled)
                            .labelsHidden()
                    }
                    .padding(.horizontal, 20.fitW)
                    .frame(height: 52.fitH)
                    .background(Color.white)
                    
                    Divider()
                        .background(Color.gray.opacity(0.3))
                    Button(action: {
                        viewModel.showClearAlert = true
                    }) {
                        HStack {
                            Text("History")
                                .foregroundColor(.black)
                                .font(.system(size: 16.fitH, weight: .medium))
                            Spacer()
                            Text("Clear")
                                .foregroundColor(.red)
                                .font(.system(size: 16.fitH, weight: .medium))
                        }
                    }
                    .padding(.horizontal, 20.fitW)
                    .frame(height: 52.fitH)
                    .background(Color.white)
                    
                    Divider()
                        .background(Color.gray.opacity(0.3))
                    
                    Button(action: {
                        viewModel.showWebView = true
                    }) {
                        HStack {
                            Text("About the app")
                                .foregroundColor(.black)
                                .font(.system(size: 16.fitH, weight: .medium))
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.gray)
                                .font(.system(size: 16.fitH, weight: .medium))
                        }
                    }
                    .padding(.horizontal, 20.fitW)
                    .frame(height: 52.fitH)
                    .background(Color.white)
                }
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 22.fitH, style: .continuous))
                .padding(.horizontal, 16.fitW)
                .padding(.top, 40.fitH)
                
                Spacer()
            }
            .alert(isPresented: $viewModel.showClearAlert) {
                Alert(
                    title: Text("Are you sure?"),
                    message: Text("This will completely clear all your data."),
                    primaryButton: .destructive(Text("Clear")) {
                        viewModel.clearAllData()
                    },
                    secondaryButton: .cancel()
                )
            }
            .sheet(isPresented: $viewModel.showWebView) {
                WebView(url: URL(string: "https://sites.google.com/view/farmkeepjournal/about-the-developer")!)
            }
        }
    }
}

#Preview {
    Tab4View()
}
