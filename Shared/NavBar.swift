import SwiftUI

struct NavBar: View {
    var title: String
    @Binding var isDoneActive: Bool
    var doneAction: () -> Void
    
    var body: some View {
        HStack {
            Button(action: {
                Router.shared.popViewController()
            }) {
                Image(.backButton)
                    .resizable()
                    .frame(width: 30.fitH, height: 30.fitH)
            }
            
            Spacer()
            
            Text(title)
                .foregroundColor(.white)
                .font(.system(size: 25.fitH, weight: .heavy))
            
            Spacer()
            
            Button(action: {
                if isDoneActive {
                    doneAction()
                }
            }) {
                Text("Done")
                    .font(.system(size: 16.fitH, weight: .heavy))
                    .foregroundColor(isDoneActive ? .orange : .gray)
            }
        }
        .padding(.horizontal, 16.fitW)
        .padding(.top, 10.fitH)
    }
}

