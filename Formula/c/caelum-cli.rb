class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.253/caelum-cli-v0.1.253-aarch64-apple-darwin.tar.gz"
  sha256 "6132052c196f0dcca7c23ccd4423621fefaf0ed0108bc3e08eee1ab8576e51da"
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
