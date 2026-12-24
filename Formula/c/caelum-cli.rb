class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.379/caelum-cli-v0.1.379-aarch64-apple-darwin.tar.gz"
  sha256 "6ab6b205089b8e40ece35afee69b716501fecdf451673a75c2bb55cf7b0dfd46"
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
