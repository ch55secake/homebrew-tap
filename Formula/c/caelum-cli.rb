class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.256/caelum-cli-v0.1.256-aarch64-apple-darwin.tar.gz"
  sha256 "08e6bce48bee77fe415b69f01bdab20771e2316af8682bd7c9ec379913698ba1"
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
