class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.274/caelum-cli-v0.1.274-aarch64-apple-darwin.tar.gz"
  sha256 "ba7cc1a5c36f787046f94c732a34a117a600245e23d0df7d6f2f4c1c3fe136b0"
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
