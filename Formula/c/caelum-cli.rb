class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.212/caelum-cli-v0.1.212-aarch64-apple-darwin.tar.gz"
  sha256 "c8fde22de8e7134d37d08e74aa6b023db37f78fb997aa15bb1f2bb26e03b440f"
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
