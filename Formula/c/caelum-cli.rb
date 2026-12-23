class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.370/caelum-cli-v0.1.370-aarch64-apple-darwin.tar.gz"
  sha256 "c064b7c307e8a6e0b178b3d0ff466dad92b96c746f57903f0c9fc84f5a90f864"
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
