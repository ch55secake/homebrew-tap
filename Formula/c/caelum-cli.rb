class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.380/caelum-cli-v0.1.380-aarch64-apple-darwin.tar.gz"
  sha256 "8d893ce2073f99d869780371ffefb120f89803a710dac83f75fed3c7e44fe503"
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
