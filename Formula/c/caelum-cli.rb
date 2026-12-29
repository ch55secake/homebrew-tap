class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.409/caelum-cli-v0.1.409-aarch64-apple-darwin.tar.gz"
  sha256 "c3e2c0f4111969ec78aa8602e8cd389b421e3b661a4cab03d20eb186e7c47def"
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
