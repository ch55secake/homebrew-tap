class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.320/caelum-cli-v0.1.320-aarch64-apple-darwin.tar.gz"
  sha256 "d0a688f5bc8ec5a1921048dd25fff054a181e87f8c26bad77db7719a382cbc3f"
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
