class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.234/caelum-cli-v0.1.234-aarch64-apple-darwin.tar.gz"
  sha256 "f084538979d60c4939ac6362b10b3f743ec45d1a4f4d66433ddcabc5ce76e655"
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
