class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.317/caelum-cli-v0.1.317-aarch64-apple-darwin.tar.gz"
  sha256 "d5359c9c6a733c1534b303aa2f3daf4c24ee863b6de36af5a6e79af2077e4f31"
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
