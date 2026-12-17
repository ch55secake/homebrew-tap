class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.290/caelum-cli-v0.1.290-aarch64-apple-darwin.tar.gz"
  sha256 "4606bc7ee0f3fbc46b20a03f86baa44c96d301502e1f023b0369f7227ffa45dc"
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
