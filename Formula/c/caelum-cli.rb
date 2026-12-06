class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.238/caelum-cli-v0.1.238-aarch64-apple-darwin.tar.gz"
  sha256 "ed1d440c3a2551f66e86b221633ced1cb382242eb91eca196f4edc89e8ddaf06"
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
