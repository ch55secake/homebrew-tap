class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.249/caelum-cli-v0.1.249-aarch64-apple-darwin.tar.gz"
  sha256 "da522df4de771a8c0709eb0a04952d3f36c723889ddf89eab2a4a2392fbcb1c4"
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
