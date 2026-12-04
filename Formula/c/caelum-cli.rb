class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.224/caelum-cli-v0.1.224-aarch64-apple-darwin.tar.gz"
  sha256 "85c34a9cd7188db53cfebb138ee73918b48be05f89be12a93d2b175e0625a1a2"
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
