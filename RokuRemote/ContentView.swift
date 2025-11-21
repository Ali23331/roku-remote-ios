import SwiftUI

struct ContentView: View {
    @StateObject var discovery = RokuDiscovery()
    @State var selected: RokuDevice?
    @State var showManualEntry = false
    @State var showKeyboard = false
    @State var manualIP = "10.0.0.12"
    @State var keyboardText = ""

    var body: some View {
        NavigationView {
            VStack {
                if let device = selected {
                    remoteUI(for: device)
                } else {
                    deviceListView
                }
            }
            .onAppear { discovery.discover() }
            .navigationTitle("Roku Remote")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Manual") {
                        showManualEntry = true
                    }
                }
            }
            .alert("Enter Roku IP Address", isPresented: $showManualEntry) {
                TextField("192.168.1.100", text: $manualIP)
                Button("Cancel", role: .cancel) { }
                Button("Connect") {
                    if !manualIP.isEmpty {
                        selected = RokuDevice(name: "Manual Roku", host: manualIP)
                    }
                }
            } message: {
                Text("Find your Roku's IP in Settings → Network → About")
            }
        }
    }

    // MARK: - Device List
    var deviceListView: some View {
        VStack {
            if discovery.devices.isEmpty {
                VStack(spacing: 20) {
                    ProgressView()
                        .scaleEffect(1.5)
                    Text("Searching for Roku devices...")
                        .font(.headline)
                        .padding()
                    Text("Make sure your iPhone and Roku are on the same Wi-Fi network")
                        .font(.caption)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                .padding()
            } else {
                List(discovery.devices) { device in
                    Button(device.name) {
                        selected = device
                    }
                }
            }
        }
    }

    // MARK: - Remote UI
    func remoteUI(for device: RokuDevice) -> some View {
        VStack(spacing: 20) {

            Text(device.name)
                .font(.title2)
                .padding(.bottom, 10)

            // Power Button
            HStack {
                remoteButton("Power", "Power", device)
                    .foregroundColor(.red)
            }
            
            HStack {
                remoteButton("Vol +", "VolumeUp", device)
                remoteButton("Vol -", "VolumeDown", device)
                remoteButton("Mute", "VolumeMute", device)
            }

            HStack {
                remoteButton("Home", "Home", device)
                remoteButton("Back", "Back", device)
                Button("⌨️ Keyboard") {
                    showKeyboard = true
                }
                .frame(width: 100, height: 60)
                .background(Color.blue)
                .foregroundColor(.white)
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            
            // App Shortcuts
            HStack {
                appButton("YouTube", "📺", device, appId: "837")
                appButton("Netflix", "🎬", device, appId: "12")
                appButton("Prime", "📦", device, appId: "13")
            }
            
            // Playback Controls
            HStack {
                remoteButton("⏪", "Rev", device)
                remoteButton("⏯️", "Play", device)
                remoteButton("⏩", "Fwd", device)
            }

            HStack {
                remoteButton("▲", "Up", device)
            }
            HStack {
                remoteButton("◀︎", "Left", device)
                remoteButton("OK", "Select", device)
                remoteButton("▶︎", "Right", device)
            }
            HStack {
                remoteButton("▼", "Down", device)
            }

            Spacer()
        }
        .padding()
        .alert("Type Text to Send", isPresented: $showKeyboard) {
            TextField("Enter text...", text: $keyboardText)
            Button("Cancel", role: .cancel) {
                keyboardText = ""
            }
            Button("Send") {
                sendKeyboardText(keyboardText, to: device)
                keyboardText = ""
            }
        } message: {
            Text("Text will be typed on your Roku")
        }
    }
    
    // MARK: - Send keyboard text
    func sendKeyboardText(_ text: String, to device: RokuDevice) {
        for char in text {
            let encoded = String(char).addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
            CommandSender.send(to: device.host, command: "Lit_\(encoded)")
            // Small delay between characters
            Thread.sleep(forTimeInterval: 0.1)
        }
    }

    // MARK: - Button builder
    func remoteButton(_ label: String, _ command: String, _ device: RokuDevice) -> some View {
        Button(action: {
            CommandSender.send(to: device.host, command: command)
        }) {
            Text(label)
                .frame(width: 100, height: 60)
                .background(Color(.systemGray5))
                .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
    
    // MARK: - App launcher button
    func appButton(_ label: String, _ emoji: String, _ device: RokuDevice, appId: String) -> some View {
        Button(action: {
            CommandSender.launchApp(on: device.host, appId: appId)
        }) {
            VStack(spacing: 4) {
                Text(emoji)
                    .font(.title2)
                Text(label)
                    .font(.caption)
            }
            .frame(width: 100, height: 60)
            .background(Color.purple.opacity(0.2))
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}
