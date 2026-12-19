class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.316/caelum-cli-v0.1.316-aarch64-apple-darwin.tar.gz"
  sha256 "f75e70fe7973ab5b301b6bcabb0170c5241fa6e282f0bc06d4ca150c3c1bae1d"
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
