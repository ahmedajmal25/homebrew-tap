class PortcaptainCli < Formula
  desc "Show, stop and find ports of local dev servers with the port command"
  homepage "https://github.com/ahmedajmal25/PortCaptain"
  url "https://github.com/ahmedajmal25/PortCaptain/releases/download/v1.2/port-command.zip"
  sha256 "fae22ed8f80bbdda9d9bb23de7fb19f4ff96d6602e00422c622fd1dce40e4f65"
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
