class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.354/caelum-cli-v0.1.354-aarch64-apple-darwin.tar.gz"
  sha256 "fe105669c7ceee6008be36e887b7f50d1e176d51574efab6175529765b275db4"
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
