class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.341/caelum-cli-v0.1.341-aarch64-apple-darwin.tar.gz"
  sha256 "22f01006b00c4bbaba75a0764cfad125ca7336265390c808d70a93db16b1cc83"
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
