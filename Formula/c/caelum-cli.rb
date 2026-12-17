class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.286/caelum-cli-v0.1.286-aarch64-apple-darwin.tar.gz"
  sha256 "47654ff5cb48517505c3c53d3fd72b1df70da7d5219da17928c614afd5dc1f65"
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
