class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.410/caelum-cli-v0.1.410-aarch64-apple-darwin.tar.gz"
  sha256 "3cc23c1bfac46b83bf019088bc9dafec715f175b1b2a39ec5446b48232b9a0aa"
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
