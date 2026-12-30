class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.424/caelum-cli-v0.1.424-aarch64-apple-darwin.tar.gz"
  sha256 "91cb4101dec9640a11606649f0ff563f120b193e2dfd4ab81af270c94674a49e"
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
