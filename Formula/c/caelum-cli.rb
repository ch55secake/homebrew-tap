class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.206/caelum-cli-v0.1.206-aarch64-apple-darwin.tar.gz"
  sha256 "1dd64e8729ab3d8f745599cc927fa68f85659757288e6af1a199a9f11a332113"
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
