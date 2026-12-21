class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.342/caelum-cli-v0.1.342-aarch64-apple-darwin.tar.gz"
  sha256 "04496144215cfdc90e59188df2be3bdf03ea9e6db04b70a834a20eb33a51c88d"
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
