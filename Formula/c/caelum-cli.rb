class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.278/caelum-cli-v0.1.278-aarch64-apple-darwin.tar.gz"
  sha256 "f58e5cc4c5b7f22c3aa5cb24db1589c41fca950c102b705654cbba11e6b58abe"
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
