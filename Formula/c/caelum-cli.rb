class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.340/caelum-cli-v0.1.340-aarch64-apple-darwin.tar.gz"
  sha256 "42299fb5e0c044ecf6e6b239c6c3822d6e563bca2fa9f2f80413e56501434161"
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
