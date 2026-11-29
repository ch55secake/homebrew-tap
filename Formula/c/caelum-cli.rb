class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.201/caelum-cli-v0.1.201-aarch64-apple-darwin.tar.gz"
  sha256 "dffa3fa43e6166c8c8815fd383a2e1557c88396c47e924d7178bd41c28c8eacd"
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
