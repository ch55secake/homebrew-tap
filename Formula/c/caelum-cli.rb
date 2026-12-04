class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.227/caelum-cli-v0.1.227-aarch64-apple-darwin.tar.gz"
  sha256 "c349bfabd25c589c136c3eb4aede34d0aa376d4d87e55ca79786b17dbd4b0dbd"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "caelum"
  end

  test do
    assert_match "caelum #{version}", shell_output("#{bin}/caelum --version")
  end
end
