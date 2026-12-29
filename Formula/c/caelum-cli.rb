class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.401/caelum-cli-v0.1.401-aarch64-apple-darwin.tar.gz"
  sha256 "ab08ed519de6c4fc145e45110a43ffafd0ffa5cabff43bfa6ee9e9b62d33b1a7"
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
