class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.295/caelum-cli-v0.1.295-aarch64-apple-darwin.tar.gz"
  sha256 "cc6beb0844a981a052e3794c49d4f921d9196e4362adab651c6579262808cc1e"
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
