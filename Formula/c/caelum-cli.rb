class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.426/caelum-cli-v0.1.426-aarch64-apple-darwin.tar.gz"
  sha256 "42a1c9bc949b598fe96a6aad43a60d757dfa5da3e55a118656b538d56b572a5c"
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
