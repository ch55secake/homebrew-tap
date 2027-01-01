class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.431/caelum-cli-v0.1.431-aarch64-apple-darwin.tar.gz"
  sha256 "3997527baf2fad96b1934e9dc3a7100d189675ef686aa0d379ab4714d250bff6"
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
