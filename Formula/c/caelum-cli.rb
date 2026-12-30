class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.427/caelum-cli-v0.1.427-aarch64-apple-darwin.tar.gz"
  sha256 "da0d3fe7cc3b53ff0fdfc24dedcf88e2f6319fb6b992b766caf3dab2ab579f1c"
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
