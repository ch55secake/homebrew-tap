class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.331/caelum-cli-v0.1.331-aarch64-apple-darwin.tar.gz"
  sha256 "997f1f55a02ce1510c0f6a9a69910296153c08cc060374729d7ccdfeff0009c9"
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
