class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.300/caelum-cli-v0.1.300-aarch64-apple-darwin.tar.gz"
  sha256 "c5768cf4843b2fdc940148d315983d2a31c81f57b13478a48a67de7c9fc6dfb7"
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
