# Homebrew tap for PortCaptain

[PortCaptain](https://github.com/ahmedajmal25/PortCaptain) shows which dev servers run on your Mac, who started them, and stops or restarts only the right one. Needs an Apple Silicon Mac with macOS 14 or later.

The menu bar app:

```bash
brew install --cask ahmedajmal25/tap/portcaptain
```

The first time, macOS says it can't check the app, because it isn't notarized by Apple. Close the message, then click **Open Anyway** in System Settings > Privacy & Security.

The optional `port` command for the terminal:

```bash
brew install ahmedajmal25/tap/portcaptain-cli
```

MacPorts also has a command called `port`. If you use MacPorts, install only the app.
