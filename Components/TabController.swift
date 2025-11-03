import SwiftUI

struct TabController: View {
    private enum Tab: Int {
        case tab1 = 0, tab2, tab3, tab4
    }

    @State private var selectedTab: Tab = .tab1
    @Namespace private var animation

    var body: some View {
        ZStack {
            Group {
                switch selectedTab {
                case .tab1:
                    Tab1View()
                case .tab2:
                    Tab2View()
                case .tab3:
                    Tab3View()
                case .tab4:
                    Tab4View()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .animation(.easeInOut(duration: 0.25), value: selectedTab)

            VStack {
                Spacer()
                customTabBar
            }
            .ignoresSafeArea(edges: .bottom)
        }
    }

    private var customTabBar: some View {
        HStack {
            tabButton(for: .tab1, selectImage: "tab1-select", deselectImage: "tab1-deselect")
            Spacer()
            tabButton(for: .tab2, selectImage: "tab2-select", deselectImage: "tab2-deselect")
            Spacer()
            tabButton(for: .tab3, selectImage: "tab3-select", deselectImage: "tab3-deselect")
            Spacer()
            tabButton(for: .tab4, selectImage: "tab4-select", deselectImage: "tab4-deselect")
        }
        .padding(.horizontal, 20.fitW)
        .padding(.top, 10.fitH)
        .padding(.bottom, 10.fitH)
        .background(
            Color.white
                .clipShape(RoundedRectangle(cornerRadius: 24.fitH, style: .continuous))
        )
        .padding(.horizontal, 20.fitW)
        .padding(.bottom, 18.fitH)
    }

    private func tabButton(for tab: Tab, selectImage: String, deselectImage: String) -> some View {
        Button(action: {
            withAnimation(.spring(response: 0.35, dampingFraction: 0.7)) {
                selectedTab = tab
            }
        }) {
            Image(selectedTab == tab ? selectImage : deselectImage)
                .renderingMode(.original)
                .resizable()
                .scaledToFit()
                .frame(width: 32.fitH, height: 32.fitH)
                .scaleEffect(selectedTab == tab ? 1.12 : 1.0)
                .matchedGeometryEffect(id: "tabIcon\(tab.rawValue)", in: animation)
                .padding(.vertical, 4.fitH)
                .frame(maxWidth: 64.fitW)
                .contentShape(Rectangle()) 
        }
        .buttonStyle(.plain)
    }

    private func safeAreaBottomInset() -> CGFloat {
        let scene = UIApplication.shared.connectedScenes
            .first { $0.activationState == .foregroundActive } as? UIWindowScene
        return scene?.windows.first?.safeAreaInsets.bottom ?? 0
    }
}

// MARK: - Preview
#Preview {
    TabController()
        .previewDisplayName("Custom TabController")
}
