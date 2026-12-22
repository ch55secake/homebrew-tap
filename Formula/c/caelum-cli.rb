class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.358/caelum-cli-v0.1.358-aarch64-apple-darwin.tar.gz"
  sha256 "97b613c8555241e30d857ffb0fffe4519c626e25f5f3a53a3c7129a2659f9bb7"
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
