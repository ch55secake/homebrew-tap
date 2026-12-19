class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.305/caelum-cli-v0.1.305-aarch64-apple-darwin.tar.gz"
  sha256 "a25bce22252bbc78ace2c056fdf76a8f8f29d29268672309cd5d34ce8d111cba"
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
