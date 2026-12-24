class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.377/caelum-cli-v0.1.377-aarch64-apple-darwin.tar.gz"
  sha256 "708c150320802da7493832a605c84f1629b0159fbdbfa9fc5cccc8f01c2c2b92"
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
