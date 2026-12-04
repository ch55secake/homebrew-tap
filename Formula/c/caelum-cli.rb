class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.215/caelum-cli-v0.1.215-aarch64-apple-darwin.tar.gz"
  sha256 "7352b7515cb49693af8d91db80e255813f5c7fff2df6c7d4c5f60ecc628b4cdd"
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
