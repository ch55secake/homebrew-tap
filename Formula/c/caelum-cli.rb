class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.338/caelum-cli-v0.1.338-aarch64-apple-darwin.tar.gz"
  sha256 "349bfd0c211e9b552ce53a4830564bc16a2c2d2f2eef6942d1c2d4d15e18983e"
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
