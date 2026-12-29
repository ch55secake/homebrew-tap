class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.417/caelum-cli-v0.1.417-aarch64-apple-darwin.tar.gz"
  sha256 "b6a54a9415e1bfbda4cec949ffc3698f4ca610492a06da70c75368032cb7844e"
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
