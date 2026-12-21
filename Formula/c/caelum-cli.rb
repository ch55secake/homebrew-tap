class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.343/caelum-cli-v0.1.343-aarch64-apple-darwin.tar.gz"
  sha256 "5c43cad1abb3246757c31a37c034bc24047492404fa59ac0f1428f3b9f5c7c96"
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
