class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.304/caelum-cli-v0.1.304-aarch64-apple-darwin.tar.gz"
  sha256 "eee25e5d2bf2f3ad93e67f1f849036c23f448d1fa3cc66aee26aae5a5e5835fe"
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
