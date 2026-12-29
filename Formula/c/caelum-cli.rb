class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.405/caelum-cli-v0.1.405-aarch64-apple-darwin.tar.gz"
  sha256 "a8e64651130bc670553bafb991c19739e50ddd6b523d70acc887f9aa6966f71a"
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
