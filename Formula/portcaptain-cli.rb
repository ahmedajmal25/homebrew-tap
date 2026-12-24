class PortcaptainCli < Formula
  desc "Show, stop and find ports of local dev servers with the port command"
  homepage "https://github.com/ahmedajmal25/PortCaptain"
  url "https://github.com/ahmedajmal25/PortCaptain/releases/download/v1.1.1/port-command.zip"
  sha256 "e7ccec817126bc154f93c9623d68b4affc1a5806ef79ccfe973da951ae6471bd"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "port"
  end

  test do
    assert_match "port kill", shell_output("#{bin}/port --help")
    assert_match(/\d+/, shell_output("#{bin}/port free 48000"))
  end
end
