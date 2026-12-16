class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.284/caelum-cli-v0.1.284-aarch64-apple-darwin.tar.gz"
  sha256 "15940f58207780b06f876af3e90d375f8129e1cc7015900642cca4d2334732d7"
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
