class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.359/caelum-cli-v0.1.359-aarch64-apple-darwin.tar.gz"
  sha256 "1fda467453f2d1239b6f1db26e93a2b5d3c86d4de9593819aaa2f0a55ef1a455"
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
