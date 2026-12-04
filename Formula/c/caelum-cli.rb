class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.229/caelum-cli-v0.1.229-aarch64-apple-darwin.tar.gz"
  sha256 "04ee2dadcd8a459745d43da9c6c1a00aa04b3c9fce8c821dc4c34315c7cc2a35"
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
