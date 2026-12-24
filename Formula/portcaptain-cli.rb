class PortcaptainCli < Formula
  desc "Show, stop and find ports of local dev servers with the port command"
  homepage "https://github.com/ahmedajmal25/PortCaptain"
  url "https://github.com/ahmedajmal25/PortCaptain/releases/download/v1.1/port-command.zip"
  sha256 "deb14792a6d711941107e6d9393715250ed6bac37419ad03481a7c3d14ec859b"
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
