import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var appState: AppState

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 18) {
                    headerCard
                    compatibilityCard
                    communityCard
                }
                .padding(.horizontal, 16)
                .padding(.top, 14)
                .padding(.bottom, 22)
            }
            .background(AppTheme.pageBackground.ignoresSafeArea())
            .navigationTitle("Configuración")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarColorScheme(.dark, for: .navigationBar)
        }
        .preferredColorScheme(.dark)
    }

    private var headerCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 5) {
                    Text("CENTRO DE CONTROL")
                        .font(.system(size: 10, weight: .bold, design: .rounded))
                        .tracking(1.5)
                        .foregroundStyle(.white.opacity(0.58))
                    Text("Configuración")
                        .font(.system(size: 25, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                }
                Spacer()
                Image(systemName: "slider.horizontal.3")
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 48, height: 48)
                    .background(Color.white.opacity(0.10), in: RoundedRectangle(cornerRadius: 15, style: .continuous))
                    .overlay(RoundedRectangle(cornerRadius: 15).stroke(AppTheme.border, lineWidth: 1))
            }
            Rectangle()
                .fill(Color.white.opacity(0.13))
                .frame(height: 1)
            HStack(spacing: 8) {
                Circle().fill(Color.white).frame(width: 6, height: 6)
                Text("5050")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(.white)
                Text("·")
                    .foregroundStyle(.white.opacity(0.35))
                Text("Información y estado de la aplicación")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(.white.opacity(0.62))
            }
        }
        .padding(18)
        .background(cardBackground)
    }

    private var compatibilityCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            sectionHeading("DISPOSITIVO", subtitle: "Estado de compatibilidad")
            HStack(spacing: 13) {
                Image(systemName: appState.isSupported ? "checkmark" : "exclamationmark")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: 44, height: 44)
                    .background(Color.white.opacity(0.11), in: RoundedRectangle(cornerRadius: 13, style: .continuous))
                    .overlay(RoundedRectangle(cornerRadius: 13).stroke(Color.white.opacity(0.20), lineWidth: 1))
                VStack(alignment: .leading, spacing: 4) {
                    Text(appState.isSupported ? "Dispositivo compatible" : "Dispositivo no compatible")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(.white)
                    Text("\(AppInfo.displayMachineName)  ·  iOS \(AppInfo.osVersion)")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(.white.opacity(0.62))
                        .lineLimit(2)
                }
                Spacer(minLength: 0)
            }
            HStack {
                Text("ESTADO")
                    .font(.system(size: 10, weight: .bold))
                    .tracking(1.1)
                    .foregroundStyle(.white.opacity(0.55))
                Spacer()
                Text(appState.isSupported ? "COMPATIBLE" : "NO COMPATIBLE")
                    .font(.system(size: 10, weight: .bold))
                    .tracking(0.7)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Color.white.opacity(0.11), in: Capsule())
                    .overlay(Capsule().stroke(Color.white.opacity(0.22), lineWidth: 1))
            }
        }
        .padding(17)
        .background(cardBackground)
    }

    private var communityCard: some View {
        VStack(alignment: .leading, spacing: 13) {
            sectionHeading("COMUNIDAD", subtitle: "Canales oficiales de 5050")
            socialButton(
                title: "Discord",
                subtitle: "Únete a la comunidad",
                symbol: "message.fill",
                url: "https://discord.gg/privatev1"
            )
            socialButton(
                title: "TikTok",
                subtitle: "@ruzzo.net",
                symbol: "music.note",
                url: "https://www.tiktok.com/@ruzzo.net?_r=1&_t=ZT-9Cev7d13AZK"
            )
        }
        .padding(17)
        .background(cardBackground)
    }

    private func sectionHeading(_ title: String, subtitle: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.system(size: 10, weight: .bold, design: .rounded))
                .tracking(1.35)
                .foregroundStyle(.white.opacity(0.58))
            Text(subtitle)
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(.white)
        }
    }

    private var cardBackground: some View {
        RoundedRectangle(cornerRadius: 21, style: .continuous)
            .fill(AppTheme.cardBackground)
            .overlay {
                RoundedRectangle(cornerRadius: 21, style: .continuous)
                    .stroke(AppTheme.border, lineWidth: 1)
            }
            .shadow(color: .black.opacity(0.22), radius: 12, x: 0, y: 6)
    }

    private func socialButton(title: String, subtitle: String, symbol: String, url: String) -> some View {
        Link(destination: URL(string: url)!) {
            HStack(spacing: 12) {
                Image(systemName: symbol)
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 43, height: 43)
                    .background(Color.white.opacity(0.10), in: RoundedRectangle(cornerRadius: 13, style: .continuous))
                    .overlay(RoundedRectangle(cornerRadius: 13).stroke(Color.white.opacity(0.16), lineWidth: 1))
                VStack(alignment: .leading, spacing: 3) {
                    Text(title)
                        .font(.system(size: 14, weight: .bold))
                        .foregroundStyle(.white)
                    Text(subtitle)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(.white.opacity(0.60))
                }
                Spacer()
                Image(systemName: "arrow.up.right")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(.white.opacity(0.72))
                    .frame(width: 30, height: 30)
                    .background(Color.white.opacity(0.07), in: Circle())
            }
            .padding(11)
            .background(Color.white.opacity(0.045), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(AppTheme.border, lineWidth: 1))
        }
        .buttonStyle(.plain)
    }
}
