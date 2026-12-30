class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.420/caelum-cli-v0.1.420-aarch64-apple-darwin.tar.gz"
  sha256 "8333aef20294ea0471494aeedc78ef4c1fc0bed0f26617cf0cf9087bd39bad05"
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
