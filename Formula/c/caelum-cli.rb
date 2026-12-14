class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.266/caelum-cli-v0.1.266-aarch64-apple-darwin.tar.gz"
  sha256 "567180fe6e4583fcd1937b1c8f4e9453f04acd7bf6c4c7e70f9bc2443158bc1d"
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
