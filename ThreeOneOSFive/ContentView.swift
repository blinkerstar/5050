import SwiftUI
import UIKit

struct ContentView: View {
    @EnvironmentObject private var patchDraftCoordinator: PatchDraftCoordinator
    @State private var selectedTab = 0

    var body: some View {
        Group {
            if selectedTab == 0 {
                PatchProjectsView()
            } else {
                SettingsView()
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(AppTheme.pageBackground.ignoresSafeArea())
        .tint(AppTheme.accent)
        .safeAreaInset(edge: .bottom, spacing: 0) {
            categoryBar
                .padding(.horizontal, 18)
                .padding(.top, 6)
                .padding(.bottom, 5)
                .background {
                    LinearGradient(
                        colors: [Color.black.opacity(0.0), Color.black.opacity(0.92), .black],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    .ignoresSafeArea(edges: .bottom)
                }
        }
        .onChange(of: patchDraftCoordinator.request?.id) { requestID in
            if requestID != nil { selectedTab = 0 }
        }
        .onChange(of: patchDraftCoordinator.importRequest?.id) { requestID in
            if requestID != nil { selectedTab = 0 }
        }
    }

    private var categoryBar: some View {
        HStack(spacing: 5) {
            categoryButton(title: "5050", symbol: "square.stack.3d.up.fill", index: 0)
            categoryButton(title: "Configuración", symbol: "gearshape.fill", index: 1)
        }
        .padding(5)
        .frame(maxWidth: 440)
        .background {
            Capsule()
                .fill(Color(white: 0.105).opacity(0.97))
                .overlay {
                    Capsule().stroke(Color.white.opacity(0.24), lineWidth: 1.15)
                }
                .shadow(color: .black.opacity(0.48), radius: 18, x: 0, y: 7)
        }
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .contain)
    }

    private func categoryButton(title: String, symbol: String, index: Int) -> some View {
        let isSelected = selectedTab == index
        return Button {
            withAnimation(.spring(response: 0.34, dampingFraction: 0.84)) {
                selectedTab = index
            }
        } label: {
            VStack(spacing: 5) {
                Image(systemName: symbol)
                    .font(.system(size: 18, weight: .semibold))
                    .symbolRenderingMode(.monochrome)
                Text(title)
                    .font(.system(size: 12, weight: isSelected ? .semibold : .medium))
                    .lineLimit(1)
                    .minimumScaleFactor(0.82)
            }
            .foregroundStyle(Color.white.opacity(isSelected ? 1.0 : 0.82))
            .frame(maxWidth: .infinity)
            .frame(height: 51)
            .background {
                if isSelected {
                    RoundedRectangle(cornerRadius: 38, style: .continuous)
                        .fill(Color.white.opacity(0.13))
                        .overlay {
                            RoundedRectangle(cornerRadius: 38, style: .continuous)
                                .stroke(Color.white.opacity(0.52), lineWidth: 1.25)
                        }
                }
            }
            .contentShape(RoundedRectangle(cornerRadius: 38, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}
