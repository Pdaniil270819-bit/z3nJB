import SwiftUI

struct ContentView: View {
    @State private var logs: [String] = [
        "[*] z3nJB инициализирован",
        "[*] Устройство: \(DeviceInfo.modelIdentifier)",
        "[*] iOS: \(DeviceInfo.systemVersion)"
    ]
    @State private var isRunning = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                // Карточка статуса
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text("z3nJB")
                            .font(.title2.bold())
                        Spacer()
                        Text("v0.1.0")
                            .font(.caption.monospaced())
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(.ultraThinMaterial)
                            .clipShape(Capsule())
                    }
                    Text("iOS \(DeviceInfo.systemVersion) • \(DeviceInfo.modelIdentifier)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding()
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 16))

                // Окно консольных логов
                ScrollViewReader { proxy in
                    ScrollView {
                        LazyVStack(alignment: .leading, spacing: 6) {
                            ForEach(Array(logs.enumerated()), id: \.offset) { index, line in
                                Text(line)
                                    .font(.system(.caption, design: .monospaced))
                                    .foregroundStyle(.green)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .id(index)
                            }
                        }
                        .padding(12)
                    }
                    .background(Color.black)
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                    )
                    .onChange(of: logs.count) { _ in
                        if let last = logs.indices.last {
                            withAnimation {
                                proxy.scrollTo(last, anchor: .bottom)
                            }
                        }
                    }
                }

                // Главная кнопка действия
                Button {
                    runAction()
                } label: {
                    HStack {
                        if isRunning {
                            ProgressView()
                                .tint(.white)
                                .padding(.trailing, 4)
                        }
                        Text(isRunning ? "Выполнение..." : "Запустить")
                            .font(.headline)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                }
                .buttonStyle(.borderedProminent)
                .disabled(isRunning)
            }
            .padding()
        }
    }

    private func runAction() {
        isRunning = true
        logs.append("[+] Запуск задачи...")
        logs.append("[i] Ядро: \(DeviceInfo.kernelVersion)")

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
            logs.append("[✓] Базовая проверка завершена")
            isRunning = false
        }
    }
}
