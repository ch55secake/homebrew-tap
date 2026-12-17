class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.294/caelum-cli-v0.1.294-aarch64-apple-darwin.tar.gz"
  sha256 "2367b04d8fb3fb5945524de92c9465f8f0fb248a6e7fea8658044361fe859daa"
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
