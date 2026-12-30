class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.421/caelum-cli-v0.1.421-aarch64-apple-darwin.tar.gz"
  sha256 "b5058970e74a40b27496b6aea28ccbce317e435b30f0842667a4603c7f2291a0"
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
