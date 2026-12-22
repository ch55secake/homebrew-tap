class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.356/caelum-cli-v0.1.356-aarch64-apple-darwin.tar.gz"
  sha256 "15253bc7fc1341373d301f9f5da4ffdd05a3bccc5f9292465b2522499366d02c"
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
