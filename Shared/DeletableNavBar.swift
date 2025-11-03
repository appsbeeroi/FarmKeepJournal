import SwiftUI

struct DeletableNavBar: View {
    var deleteAction: () -> Void
    var editAction: () -> Void
    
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
            
            Button(action: {
                editAction()
            }) {
                Image(.editButton)
                    .resizable()
                    .frame(width: 53.fitW, height: 22.fitH)
            }
            .padding(.trailing)
            
            Button(action: {
                deleteAction()
            }) {
                Image(.deleteButton)
                    .resizable()
                    .frame(width: 72.fitW, height: 22.fitH)
            }
        }
        .padding(.horizontal, 16.fitW)
    }
}
