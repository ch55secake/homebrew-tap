class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.376/caelum-cli-v0.1.376-aarch64-apple-darwin.tar.gz"
  sha256 "13927912eb63b5bf9c53a91ab7ac3fd5cf3ef1efab40918440fc2ad8e333549d"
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
