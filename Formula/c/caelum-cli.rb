class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.392/caelum-cli-v0.1.392-aarch64-apple-darwin.tar.gz"
  sha256 "71d0e7f66df9710dc844b301ba00efd9b093ee5af2f2ee6c7886670fa9cbf1b6"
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
