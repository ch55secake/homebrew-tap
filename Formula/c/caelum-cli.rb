class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.200/caelum-cli-v0.1.200-aarch64-apple-darwin.tar.gz"
  sha256 "7d3dc15e52e3d499449c2b6e1b8cbfc5d0dfe58b85208457f1bd4e667654deec"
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
