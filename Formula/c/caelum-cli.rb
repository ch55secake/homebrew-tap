class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.241/caelum-cli-v0.1.241-aarch64-apple-darwin.tar.gz"
  sha256 "c44c311debe5d953e06847ed3228b64489089522e3a69608f903e35f0d3f0a94"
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
