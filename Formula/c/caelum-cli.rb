class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.244/caelum-cli-v0.1.244-aarch64-apple-darwin.tar.gz"
  sha256 "1918689c0336d3909ecb69eaf1d3e61cbec62ed9999facf0c7769733cfd48a35"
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
