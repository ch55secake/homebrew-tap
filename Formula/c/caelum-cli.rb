class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.390/caelum-cli-v0.1.390-aarch64-apple-darwin.tar.gz"
  sha256 "5918a1d412799559e8abf5a3a3af8aaaafc25e647c2a6f4043c70cf7427d91c9"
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
