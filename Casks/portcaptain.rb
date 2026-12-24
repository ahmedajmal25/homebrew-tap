cask "portcaptain" do
  version "1.3"
  sha256 "d48e4ed02fa6be53e77d9846bc4fa194b8d021b376894d8f7b69e071bc9607b4"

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
