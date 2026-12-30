import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var appState: AppState

    var body: some View {
        NavigationStack {
            ZStack {
                AppTheme.pageBackground.ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Información de la web")
                                .font(.headline)
                                .foregroundStyle(.white)
                            Text("5050")
                                .font(.system(size: 24, weight: .bold, design: .rounded))
                                .foregroundStyle(AppTheme.accent)
                            Text("Centro de información y compatibilidad de 5050.")
                                .font(.subheadline)
                                .foregroundStyle(.white.opacity(0.68))
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(18)
                        .background(cardBackground)

                        VStack(alignment: .leading, spacing: 12) {
                            Text("Compatibilidad")
                                .font(.headline)
                                .foregroundStyle(.white)
                            HStack(spacing: 10) {
                                Image(systemName: appState.isSupported ? "checkmark.circle.fill" : "xmark.octagon.fill")
                                    .font(.title2)
                                    .foregroundStyle(appState.isSupported ? Color.green : Color.red)
                                VStack(alignment: .leading, spacing: 3) {
                                    Text(appState.isSupported ? "Dispositivo compatible" : "Dispositivo no compatible")
                                        .font(.system(size: 15, weight: .semibold))
                                        .foregroundStyle(.white)
                                    Text("\(AppInfo.displayMachineName) · iOS \(AppInfo.osVersion)")
                                        .font(.caption)
                                        .foregroundStyle(.white.opacity(0.65))
                                }
                                Spacer(minLength: 0)
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(18)
                        .background(cardBackground)

                        VStack(alignment: .leading, spacing: 12) {
                            Text("Mis redes sociales")
                                .font(.headline)
                                .foregroundStyle(.white)
                            socialButton(title: "Discord", subtitle: "Únete a la comunidad", symbol: "message.fill", url: "https://discord.gg/privatev1")
                            socialButton(title: "TikTok", subtitle: "@ruzzo.net", symbol: "music.note", url: "https://www.tiktok.com/@ruzzo.net?_r=1&_t=ZT-9Cev7d13AZK")
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(18)
                        .background(cardBackground)
                    }
                    .padding(16)
                }
            }
            .navigationTitle("Configuración")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
    }

    private var cardBackground: some View {
        RoundedRectangle(cornerRadius: 18, style: .continuous)
            .fill(AppTheme.cardBackground)
            .overlay {
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .stroke(AppTheme.border, lineWidth: 1)
            }
    }

    private func socialButton(title: String, subtitle: String, symbol: String, url: String) -> some View {
        Link(destination: URL(string: url)!) {
            HStack(spacing: 12) {
                Image(systemName: symbol)
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(AppTheme.accent)
                    .frame(width: 42, height: 42)
                    .background(AppTheme.accent.opacity(0.13), in: RoundedRectangle(cornerRadius: 12))
                VStack(alignment: .leading, spacing: 3) {
                    Text(title).font(.system(size: 15, weight: .bold)).foregroundStyle(.white)
                    Text(subtitle).font(.caption).foregroundStyle(.white.opacity(0.62))
                }
                Spacer()
                Image(systemName: "arrow.up.right")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(AppTheme.accent)
            }
            .padding(11)
            .background(Color.black.opacity(0.24), in: RoundedRectangle(cornerRadius: 14))
            .overlay(RoundedRectangle(cornerRadius: 14).stroke(AppTheme.border.opacity(0.8), lineWidth: 1))
        }
    }
}
