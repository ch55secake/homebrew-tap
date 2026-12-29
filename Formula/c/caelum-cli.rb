class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.404/caelum-cli-v0.1.404-aarch64-apple-darwin.tar.gz"
  sha256 "83d82990ff7c7a24c02863cb787c0af82365afa575b71aec0a04f12e632ae5c2"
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
