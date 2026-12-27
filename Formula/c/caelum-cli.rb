class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.389/caelum-cli-v0.1.389-aarch64-apple-darwin.tar.gz"
  sha256 "66c24a6adc749520664d0ecd77a22110610cffc6bcb5fff6f28cb81624a1e36e"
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
