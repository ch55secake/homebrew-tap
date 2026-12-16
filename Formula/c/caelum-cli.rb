class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.283/caelum-cli-v0.1.283-aarch64-apple-darwin.tar.gz"
  sha256 "5af32cf3ccde69755b02f5c1580e41d37d34413a7dd5c9df89f7aeebcf4ab0a6"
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
