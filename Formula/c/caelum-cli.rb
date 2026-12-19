class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.323/caelum-cli-v0.1.323-aarch64-apple-darwin.tar.gz"
  sha256 "a114ad3c2d871805228bf13d04e9928566a776bd363b6d8abf36390011cf2862"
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
