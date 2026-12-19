class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.314/caelum-cli-v0.1.314-aarch64-apple-darwin.tar.gz"
  sha256 "aeee6657ac7b2b1a25d4230282f4e8e6edc9fb5e1f896359477b5c619f54d729"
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
