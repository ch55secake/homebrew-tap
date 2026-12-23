class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.363/caelum-cli-v0.1.363-aarch64-apple-darwin.tar.gz"
  sha256 "a9b1d0e293fd439f8d3804cb04421e0ad66a160c91dd3ebf1c59de7993767092"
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
