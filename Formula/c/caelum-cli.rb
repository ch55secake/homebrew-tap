class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.231/caelum-cli-v0.1.231-aarch64-apple-darwin.tar.gz"
  sha256 "8180fe005f2e787e32265e0a2ed52537c0043a08c8aa7db08badc36e8f773005"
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
