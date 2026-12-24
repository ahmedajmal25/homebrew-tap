class PortcaptainCli < Formula
  desc "Show, stop and find ports of local dev servers with the port command"
  homepage "https://github.com/ahmedajmal25/PortCaptain"
  url "https://github.com/ahmedajmal25/PortCaptain/releases/download/v1.3/port-command.zip"
  sha256 "6ab8be695b8c09878b644dd805870dd9ccf8629f54ca5c72caa015f2f766bc9d"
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
