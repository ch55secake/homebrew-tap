class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.332/caelum-cli-v0.1.332-aarch64-apple-darwin.tar.gz"
  sha256 "e7b635155e4af66b0c5e4c8bb1da08727b19939dd5df1e24f7024d689aa486fb"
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
