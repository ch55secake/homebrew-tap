class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.230/caelum-cli-v0.1.230-aarch64-apple-darwin.tar.gz"
  sha256 "bb5c3b397e459f96425c0922f604e64fc3fe1d3bbe8d5da1065449c3a093011a"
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
