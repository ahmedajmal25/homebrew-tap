cask "portcaptain" do
  version "1.2"
  sha256 "268a9926866f3fb8ca38c7cf017e99c0de52ad103332eb603c31cf2bf38c741e"

  url "https://github.com/ahmedajmal25/PortCaptain/releases/download/v#{version}/PortCaptain.zip"
  name "PortCaptain"
  desc "Menu bar app that shows, stops and starts local dev servers"
  homepage "https://github.com/ahmedajmal25/PortCaptain"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "PortCaptain.app"

  uninstall quit: "io.github.ahmedajmal25.PortCaptain"

  zap trash: [
    "~/Library/Application Support/PortCaptain",
    "~/Library/Logs/PortCaptain",
    "~/Library/Preferences/io.github.ahmedajmal25.PortCaptain.plist",
  ]

  caveats <<~EOS
    PortCaptain is not notarized by Apple, so macOS blocks it the first time.
    Open it, close the message, then click "Open Anyway" in
    System Settings > Privacy & Security.
  EOS
end
