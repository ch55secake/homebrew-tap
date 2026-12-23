class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.372/caelum-cli-v0.1.372-aarch64-apple-darwin.tar.gz"
  sha256 "7124c2cc48fbf056a1fe19c0c754aba80f3c8c7a2c1c80f3caf5facc20844452"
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
