class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.273/caelum-cli-v0.1.273-aarch64-apple-darwin.tar.gz"
  sha256 "adde7ded60a7b28f1b0fd45debf6a7911706dfd0da4c95716295147e4fdd83a8"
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
