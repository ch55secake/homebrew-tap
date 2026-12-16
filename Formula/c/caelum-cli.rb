class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.279/caelum-cli-v0.1.279-aarch64-apple-darwin.tar.gz"
  sha256 "1626701c9e894a6145f7a5be8a07cf524e264521448a60f0f3d3ed830dfc601b"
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
