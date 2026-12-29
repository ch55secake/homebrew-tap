class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.400/caelum-cli-v0.1.400-aarch64-apple-darwin.tar.gz"
  sha256 "093084640fb2fee0aec178c7a8be243c36c5b29f533651eda251429ef20f6650"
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
