class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.298/caelum-cli-v0.1.298-aarch64-apple-darwin.tar.gz"
  sha256 "31ccd9cf6fc266a0cc8a82216a450259d9e363b3a14f650f1ff1c656fc0dc27e"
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
