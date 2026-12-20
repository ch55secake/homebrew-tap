class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.337/caelum-cli-v0.1.337-aarch64-apple-darwin.tar.gz"
  sha256 "051b8d2d597bb86693ea52dee3d6a31799a0d27d6cd9275141a815a5d7a4da67"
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
