class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.367/caelum-cli-v0.1.367-aarch64-apple-darwin.tar.gz"
  sha256 "2fdd2dda2cfbbdb5ff191f2fd869ee5d627f0391b84cf8603fd70637455840b9"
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
