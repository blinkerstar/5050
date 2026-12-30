import SwiftUI
import UIKit

struct ContentView: View {
    @Environment(\.appLanguage) private var language
    @EnvironmentObject private var patchDraftCoordinator: PatchDraftCoordinator
    @State private var selectedTab = 0

    var body: some View {
        VStack(spacing: 0) {
            Group {
                if selectedTab == 0 {
                    PatchProjectsView()
                } else {
                    SettingsView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            categoryBar
        }
        .background(AppTheme.pageBackground.ignoresSafeArea())
        .tint(AppTheme.accent)
        .onChange(of: patchDraftCoordinator.request?.id) { requestID in
            if requestID != nil { selectedTab = 0 }
        }
        .onChange(of: patchDraftCoordinator.importRequest?.id) { requestID in
            if requestID != nil { selectedTab = 0 }
        }
    }

    private var categoryBar: some View {
        HStack(spacing: 0) {
            categoryButton(title: "5050", symbol: "square.and.arrow.down", index: 0)
            categoryButton(title: "Configuración", symbol: "gearshape.fill", index: 1)
        }
        .padding(.top, 8)
        .padding(.bottom, 5)
        .background(.ultraThinMaterial)
        .overlay(alignment: .top) {
            Rectangle().fill(AppTheme.border).frame(height: 1)
        }
    }

    private func categoryButton(title: String, symbol: String, index: Int) -> some View {
        let isSelected = selectedTab == index
        return Button {
            withAnimation(.spring(response: 0.28, dampingFraction: 0.82)) {
                selectedTab = index
            }
        } label: {
            VStack(spacing: 5) {
                Text(title)
                    .font(.system(size: 10, weight: .bold, design: .rounded))
                    .foregroundStyle(isSelected ? AppTheme.accent : .clear)
                    .padding(.horizontal, 11)
                    .padding(.vertical, 4)
                    .background {
                        Capsule().fill(isSelected ? AppTheme.accent.opacity(0.16) : .clear)
                    }
                    .overlay {
                        Capsule().stroke(isSelected ? AppTheme.accent.opacity(0.65) : .clear, lineWidth: 1)
                    }
                Image(systemName: symbol)
                    .font(.system(size: 18, weight: .semibold))
                Text(title)
                    .font(.system(size: 11, weight: isSelected ? .bold : .medium))
            }
            .foregroundStyle(isSelected ? AppTheme.accent : Color.white.opacity(0.58))
            .frame(maxWidth: .infinity)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}
