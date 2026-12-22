class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.346/caelum-cli-v0.1.346-aarch64-apple-darwin.tar.gz"
  sha256 "d2a4c5bc3321627e9c7663a0874fa5923171006179b34a0e0dd7a2f2e4a7f4d5"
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
