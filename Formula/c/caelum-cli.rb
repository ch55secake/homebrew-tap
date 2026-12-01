class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.213/caelum-cli-v0.1.213-aarch64-apple-darwin.tar.gz"
  sha256 "6318039de97b41c37dca7e99d24488a5c4002613fdf7b72c4e8b8ab79901333b"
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
