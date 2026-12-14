class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.267/caelum-cli-v0.1.267-aarch64-apple-darwin.tar.gz"
  sha256 "545875c0cd541611a0571cf4f22097daa96602f507b6b5a692e0284e7624d3f0"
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
