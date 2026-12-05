class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.232/caelum-cli-v0.1.232-aarch64-apple-darwin.tar.gz"
  sha256 "75bcef9145df55ccd9094a98a0e23fa4214e10af177e5e8463538df31e45b1d9"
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
