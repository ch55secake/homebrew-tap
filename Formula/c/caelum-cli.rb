class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.336/caelum-cli-v0.1.336-aarch64-apple-darwin.tar.gz"
  sha256 "55c32ca3abd856b6c0619399ae78d8c745326ed93a15371f12a62fe09b470dbb"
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
