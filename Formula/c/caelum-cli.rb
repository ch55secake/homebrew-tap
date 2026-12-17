class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.291/caelum-cli-v0.1.291-aarch64-apple-darwin.tar.gz"
  sha256 "a9dca280cebfcb5e4dcf1a626f52f1c173126c6cd238042615ff1679d391b679"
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
