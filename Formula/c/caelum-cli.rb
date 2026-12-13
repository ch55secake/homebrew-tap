class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.261/caelum-cli-v0.1.261-aarch64-apple-darwin.tar.gz"
  sha256 "0a655a90af60b11a91d434114865dc7f9b0c9077f4b2dadc212d0c0cd1cc1b50"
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
