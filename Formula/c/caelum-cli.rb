class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.254/caelum-cli-v0.1.254-aarch64-apple-darwin.tar.gz"
  sha256 "507c83115412a74184bc6ff6ac2e16642e3b4b3465322053cba03b28442adced"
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
