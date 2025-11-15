# 🎮 Roku Remote App

A complete SwiftUI app for controlling Roku devices on your local network.

## ✨ Features

- **Auto-discovery** - Finds all Roku devices on your Wi-Fi network automatically
- **Full remote control** - Volume, navigation, Home, Back, Select
- **No authentication needed** - Works immediately, no pairing required
- **Clean UI** - Simple, intuitive SwiftUI interface

## 🚀 Installation

### Just Open & Run — It's Already a Real Xcode Project!

1. **Double-click** `RokuRemote.xcodeproj` to open in Xcode
2. **Connect your iPhone** via USB
3. **Select your iPhone** as the run destination (top bar in Xcode)
4. **Press Run ▶** (or Cmd+R)

That's it! The app installs directly to your iPhone.

> **Note**: First time only, you may need to:
> - Trust your Mac on iPhone if prompted
> - Trust your developer certificate: Settings → General → VPN & Device Management → Trust your Apple ID

## 📱 How to Use

1. **Launch the app** on your iPhone
2. **Connect to the same Wi-Fi** as your Roku device
3. **Select your Roku** from the discovered devices list
4. **Control your Roku** with the remote buttons

## 🎯 Available Commands

- **Vol +/Vol -** - Volume control
- **Home** - Go to Roku home screen
- **Back** - Go back
- **Navigation** - ▲ ▼ ◀︎ ▶︎ directional pad
- **OK** - Select/confirm

## 🔧 Technical Details

- Uses **SSDP/Bonjour** for device discovery
- Sends commands via **Roku's HTTP API** (port 8060)
- No external dependencies required
- iOS 14.0+ compatible

## 🎨 Customization Ideas

Want to add more features? Consider:

- ⌨️ Keyboard input for search
- 📺 App launcher (Netflix, YouTube, etc.)
- 🎨 Custom themes and colors
- 💫 Haptic feedback
- 🔌 Power on/off controls
- ⌚ Apple Watch companion app
- 💾 Save favorite devices
- 🔊 Mute button

## 📋 Requirements

- macOS with Xcode 12+
- iPhone running iOS 14+
- Roku device on same Wi-Fi network
- Apple ID (free developer account)

## 📂 Project Structure

```
RokuRemote/
├── RokuRemote.xcodeproj          ← Double-click to open in Xcode
├── RokuRemote/
│   ├── RokuRemoteApp.swift       ← App entry point
│   ├── ContentView.swift         ← Main UI
│   ├── RokuDevice.swift          ← Device model
│   ├── RokuDiscovery.swift       ← SSDP discovery
│   ├── CommandSender.swift       ← HTTP command sender
│   ├── Info.plist                ← App permissions & metadata
│   └── Assets.xcassets/          ← App icons & colors
└── README.md
```

## ⚡ Quick Start Checklist

- [ ] Double-click `RokuRemote.xcodeproj`
- [ ] Connect iPhone via USB
- [ ] Select iPhone as target in Xcode
- [ ] Press Run ▶ (or Cmd+R)
- [ ] Trust certificate on iPhone (if prompted)
- [ ] Launch app and discover Roku devices

---

**Enjoy your personal Roku remote! 🎉**
