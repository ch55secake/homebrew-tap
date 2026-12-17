class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.292/caelum-cli-v0.1.292-aarch64-apple-darwin.tar.gz"
  sha256 "e06ebaa4ab3c05e7146e379c855694a0ec6b5e0c361f2366ca4c15d6d4f211c3"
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
