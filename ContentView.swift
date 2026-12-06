import SwiftUI

struct ContentView: View {
    @State private var sample = ""

    private let background = Color(red: 0.055, green: 0.063, blue: 0.078)
    private let card = Color(red: 0.10, green: 0.11, blue: 0.14)
    private let accent = Color(red: 0.61, green: 0.30, blue: 1.0)

    var body: some View {
        ZStack {
            background.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 22) {
                    VStack(spacing: 6) {
                        Text("Fasterboard")
                            .font(.system(size: 34, weight: .bold))
                            .foregroundColor(.white)
                        Text("Type faster and send automatically.")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    .padding(.top, 36)

                    VStack(alignment: .leading, spacing: 16) {
                        step(1, "Open Settings", "Tap Keyboards and turn on Fasterboard.")
                        step(2, "Switch keyboards", "In any app, hold the globe key and choose Fasterboard.")
                        step(3, "Set it up", "Tap the ••• button above the keys to turn on Auto Alpha or Auto Numbers.")
                        Button(action: openSettings) {
                            Text("Open Settings")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 14)
                                .background(accent)
                                .cornerRadius(14)
                        }
                    }
                    .padding(18)
                    .background(card)
                    .cornerRadius(18)

                    TextField("Tap here and type to test the keyboard", text: $sample)
                        .padding(16)
                        .background(card)
                        .cornerRadius(14)
                        .foregroundColor(.white)

                    VStack(spacing: 12) {
                        Text("LIKE WHAT ?")
                            .font(.system(size: 14, weight: .medium))
                            .tracking(5)
                            .foregroundStyle(
                                LinearGradient(colors: [.white, accent], startPoint: .top, endPoint: .bottom)
                            )
                        HStack(spacing: 20) {
                            logo("ic_tiktok", "https://www.tiktok.com/@weessammm")
                            logo("ic_whatsapp", "https://whatsapp.com/channel/0029Vb91jCrI1rcaLzqgdv3J")
                        }
                    }
                    .padding(.top, 8)
                }
                .padding(20)
            }
        }
    }

    private func step(_ number: Int, _ title: String, _ detail: String) -> some View {
        HStack(alignment: .top, spacing: 14) {
            Text("\(number)")
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(.white)
                .frame(width: 28, height: 28)
                .background(accent)
                .clipShape(Circle())
            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                Text(detail)
                    .font(.system(size: 13))
                    .foregroundColor(.gray)
            }
        }
    }

    private func logo(_ name: String, _ url: String) -> some View {
        Link(destination: URL(string: url)!) {
            Image(name)
                .resizable()
                .scaledToFit()
                .frame(width: 44, height: 44)
        }
    }

    private func openSettings() {
        if let url = URL(string: UIApplication.openSettingsURLString) {
            UIApplication.shared.open(url)
        }
    }
}
