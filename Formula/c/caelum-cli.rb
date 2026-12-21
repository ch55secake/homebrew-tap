class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.339/caelum-cli-v0.1.339-aarch64-apple-darwin.tar.gz"
  sha256 "c1b5b0b9ed50a9676257b408ece779f2881602b95e79df3283bc90fb7bf54f39"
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
