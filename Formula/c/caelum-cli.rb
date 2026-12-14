class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.269/caelum-cli-v0.1.269-aarch64-apple-darwin.tar.gz"
  sha256 "4ff4ae618c16017e7b87bd622be3634bb779c95c64b1f42c23e1687fe99aa81c"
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
