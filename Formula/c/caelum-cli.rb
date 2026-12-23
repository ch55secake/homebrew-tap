class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.373/caelum-cli-v0.1.373-aarch64-apple-darwin.tar.gz"
  sha256 "914c2c9f067e98c8d78365c744cebb8f73c6632763973018928ab0f8897ac071"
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
