import SwiftUI
import PartyUI

struct LunarnelHomeView: View {
    @EnvironmentObject private var mgr: laramgr
    @State private var showPasscode = false

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottom) {
                LunarnelBackground()

                ScrollView {
                    VStack(spacing: 22) {
                        VStack(spacing: 12) {
                            Image("LunarnelIcon")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 88, height: 88)
                                .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 22, style: .continuous)
                                        .stroke(Color.lunarnelWhite.opacity(0.25), lineWidth: 1)
                                )
                                .shadow(color: Color.lunarnelPurple.opacity(0.55), radius: 24, y: 10)

                            Text("Lunarnel")
                                .font(.largeTitle.bold())
                                .foregroundStyle(Color.lunarnelWhite)

                            Text("iOS 27 • PartyUI")
                                .font(.subheadline)
                                .foregroundStyle(Color.lunarnelGreen)
                        }
                        .padding(.top, 12)

                        HStack(spacing: 12) {
                            Button {
                                offsets_init()
                                mgr.run()
                            } label: {
                                ButtonLabel(text: "Exploit", icon: "bolt.fill")
                            }
                            .buttonStyle(FancyButtonStyle(color: .lunarnelGreen))

                            Button {
                                showPasscode = true
                            } label: {
                                ButtonLabel(text: "Passcode", icon: "lock.shield.fill")
                            }
                            .buttonStyle(FancyButtonStyle(color: .lunarnelPurple))
                        }

                        NavigationLink {
                            ContentView()
                        } label: {
                            NavigationLabel(text: "System & KRW", icon: "cpu")
                                .foregroundStyle(Color.lunarnelWhite)
                                .padding()
                                .background(Color.lunarnelWhite.opacity(0.06), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                        }
                        .buttonStyle(.plain)
                        .modifier(FadeAnimation())

                        NavigationLink {
                            LogsView(logger: globallogger)
                        } label: {
                            NavigationLabel(text: "Logs", icon: "terminal")
                                .foregroundStyle(Color.lunarnelWhite)
                                .padding()
                                .background(Color.lunarnelWhite.opacity(0.06), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                        }
                        .buttonStyle(.plain)
                        .modifier(FadeAnimation())
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 140)
                }

                VStack(spacing: 8) {
                    Button {
                        mgr.respring()
                    } label: {
                        ButtonLabel(text: "Respring", icon: "arrow.clockwise")
                    }
                    .buttonStyle(PrimaryButtonStyle(color: .lunarnelPurple))

                    Button("Panic!") {
                        mgr.panic()
                    }
                    .buttonStyle(TinyButtonStyle(color: .lunarnelWhite))
                }
                .modifier(OverlayBackground(stickBottomPadding: true))
            }
            .preferredColorScheme(.dark)
            .sheet(isPresented: $showPasscode) {
                LunarnelPasscodeView(mgr: mgr)
            }
        }
    }
}
