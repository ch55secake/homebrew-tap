class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.329/caelum-cli-v0.1.329-aarch64-apple-darwin.tar.gz"
  sha256 "70166391ba44a502cdf9f88bbeac2904a6933670d00bd79ff681d23b1661ba4c"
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
