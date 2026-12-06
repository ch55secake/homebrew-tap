class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.237/caelum-cli-v0.1.237-aarch64-apple-darwin.tar.gz"
  sha256 "6da2a7978814d1f813ef65dd1b65d3255a604ab3c64ad113e8945bd007712096"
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
