class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.321/caelum-cli-v0.1.321-aarch64-apple-darwin.tar.gz"
  sha256 "c10cd6e49f42a22222dc6de742ee8d4a337f568dd43df5805f825eb7ca041dd0"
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
