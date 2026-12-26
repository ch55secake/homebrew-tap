class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.386/caelum-cli-v0.1.386-aarch64-apple-darwin.tar.gz"
  sha256 "1d7a260d9be803d7e18a58e37e8f026eea04d876200a073779e365de280eb868"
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
