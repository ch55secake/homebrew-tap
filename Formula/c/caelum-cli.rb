class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.388/caelum-cli-v0.1.388-aarch64-apple-darwin.tar.gz"
  sha256 "d1a25c9035e2b3fadb89fb220badca29d35528ca638173f6cf98b47df6e34376"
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
