import SwiftUI

@main
struct z3nJBApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @State private var log = "[*] z3nJB v1.0 (Rootless)\n"
    @State private var isRunning = false

    var body: some View {
        VStack(spacing: 16) {
            VStack(spacing: 4) {
                Text("z3nJB")
                    .font(.largeTitle.bold())
                Text("iOS 16.0 — 26.0.1 • Rootless")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            .padding(.top, 12)

            ScrollView {
                Text(log)
                    .font(.system(.footnote, design: .monospaced))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(12)
            }
            .background(Color(.secondarySystemBackground))
            .cornerRadius(12)

            Button(action: startJailbreak) {
                Text(isRunning ? "Выполнение..." : "Jailbreak")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
            }
            .buttonStyle(.borderedProminent)
            .disabled(isRunning)
        }
        .padding()
        .onAppear {
            let arch = String(cString: get_device_arch())
            let iosVer = UIDevice.current.systemVersion
            log += "[*] Устройство: \(arch) | iOS \(iosVer)\n"
        }
    }

    private func startJailbreak() {
        isRunning = true
        log += "[*] Проверка среды /var/jb...\n"

        let status = check_jb_environment()
        switch status {
        case 2:
            log += "[+] Права root активны!\n"
        case 1:
            log += "[!] Найдена директория /var/jb (требуется реактивация)\n"
        default:
            log += "[-] Среда не модифицирована. Ожидание модуля ядра...\n"
        }
        isRunning = false
    }
}
