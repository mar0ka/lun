import SwiftUI
import PartyUI

struct LunarnelPasscodeView: View {
    @ObservedObject var mgr: laramgr
    @ObservedObject private var passcodeThemeManager = PasscodeThemeManager.shared

    @State private var selectedKeys: [String: Data] = [:]
    @State private var showImagePicker: String?
    @State private var processing = false
    @State private var statusMessage: String = ""

    private let passcodeKeyLayout: [String?] = [
        "1", "2", "3",
        "4", "5", "6",
        "7", "8", "9",
        nil, "0", nil
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                LunarnelBackground()

                ScrollView {
                    VStack(spacing: 16) {
                        NavigationLink {
                            PasscodeExploreView(mgr: mgr) { _ in }
                        } label: {
                            NavigationLabel(text: "Explore Themes", icon: "sparkles")
                                .foregroundStyle(Color.lunarnelWhite)
                                .padding()
                                .background(Color.lunarnelWhite.opacity(0.06), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                        }
                        .buttonStyle(.plain)
                        .modifier(FadeAnimation())

                        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 3), spacing: 10) {
                            ForEach(Array(passcodeKeyLayout.enumerated()), id: \.offset) { _, keyId in
                                if let keyId {
                                    Button {
                                        showImagePicker = keyId
                                    } label: {
                                        ZStack {
                                            if let data = selectedKeys[keyId], let uiImage = UIImage(data: data) {
                                                Image(uiImage: uiImage)
                                                    .resizable()
                                                    .scaledToFill()
                                            } else {
                                                RoundedRectangle(cornerRadius: 18, style: .continuous)
                                                    .fill(Color.lunarnelWhite.opacity(0.07))
                                            }

                                            VStack {
                                                HStack {
                                                    Spacer()
                                                    Text(keyId)
                                                        .font(.caption.weight(.semibold).monospaced())
                                                        .foregroundStyle(Color.lunarnelWhite)
                                                        .padding(.horizontal, 7)
                                                        .padding(.vertical, 3)
                                                        .background(.ultraThinMaterial, in: Capsule())
                                                }
                                                Spacer()
                                            }
                                            .padding(6)
                                        }
                                        .aspectRatio(1, contentMode: .fit)
                                        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 18, style: .continuous)
                                                .stroke(
                                                    selectedKeys[keyId] != nil ? Color.lunarnelGreen.opacity(0.75) : Color.lunarnelWhite.opacity(0.15),
                                                    lineWidth: 1
                                                )
                                        )
                                    }
                                    .buttonStyle(.plain)
                                    .modifier(FadeAnimation())
                                } else {
                                    Color.clear.aspectRatio(1, contentMode: .fit)
                                }
                            }
                        }
                        .padding(14)
                        .background(Color.lunarnelWhite.opacity(0.05), in: RoundedRectangle(cornerRadius: 22, style: .continuous))

                        Button {
                            statusMessage = "Ready: \(selectedKeys.count) key(s) selected"
                        } label: {
                            ButtonLabel(text: "Apply Passcode Theme", icon: "checkmark.shield.fill")
                        }
                        .buttonStyle(FancyButtonStyle(color: .lunarnelGreen))
                        .disabled(selectedKeys.isEmpty || processing || passcodeThemeManager.isApplying)

                        Button {
                            selectedKeys.removeAll()
                            statusMessage = ""
                        } label: {
                            ButtonLabel(text: "Clear All Keys", icon: "trash")
                        }
                        .buttonStyle(TranslucentButtonStyle(color: .red))

                        if !statusMessage.isEmpty {
                            Text(statusMessage)
                                .font(.footnote.monospaced())
                                .foregroundStyle(Color.lunarnelGreen)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }
                    .padding(20)
                }
            }
            .navigationTitle("Passcode")
            .navigationBarTitleDisplayMode(.inline)
            .preferredColorScheme(.dark)
            .sheet(item: $showImagePicker) { keyId in
                ImagePicker(imageData: $selectedKeys[keyId])
            }
        }
    }
}
