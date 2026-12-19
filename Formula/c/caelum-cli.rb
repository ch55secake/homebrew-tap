class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.303/caelum-cli-v0.1.303-aarch64-apple-darwin.tar.gz"
  sha256 "822444fbea87e5a5818b9a31c48e20db0f17971362a00eb11ce9153283ba8326"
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
