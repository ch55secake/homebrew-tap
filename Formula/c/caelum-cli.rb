class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.382/caelum-cli-v0.1.382-aarch64-apple-darwin.tar.gz"
  sha256 "d6919080388338774d6f2c056eac7cc760658a677fa6185325a1d00943cd5cd9"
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
