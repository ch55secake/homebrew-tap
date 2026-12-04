class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.223/caelum-cli-v0.1.223-aarch64-apple-darwin.tar.gz"
  sha256 "a22e4dcce38fecf5012668271ff72c969fe9e01d133739ddbea1c27f342d984c"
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
