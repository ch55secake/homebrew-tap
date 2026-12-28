class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.393/caelum-cli-v0.1.393-aarch64-apple-darwin.tar.gz"
  sha256 "54a0f23b48291511a73fea3fc3e59829f294aa7c1b1a8163923e75e512219112"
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
