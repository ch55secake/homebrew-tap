class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.407/caelum-cli-v0.1.407-aarch64-apple-darwin.tar.gz"
  sha256 "8d46a170474b79f5ce983e8c68ec1eb46a80a7070b53a6c937622f23093ab592"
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
