class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.415/caelum-cli-v0.1.415-aarch64-apple-darwin.tar.gz"
  sha256 "ef430aa9ee6acd88687c5b8af05c9c7564fabbcff7d24b23c15a2e0e611624d3"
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
