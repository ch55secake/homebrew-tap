class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.257/caelum-cli-v0.1.257-aarch64-apple-darwin.tar.gz"
  sha256 "b86b78e0e50017373ba4aea94035e31a6bc16afa6c3e06d113149adb3e04171c"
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
