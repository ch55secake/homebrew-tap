class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.306/caelum-cli-v0.1.306-aarch64-apple-darwin.tar.gz"
  sha256 "3edc67ac7f3b99d4b876264daffe79dfe91cd21bbaa0af8332a17ec1a020853f"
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
