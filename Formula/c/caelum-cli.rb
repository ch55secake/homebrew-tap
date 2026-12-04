class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.219/caelum-cli-v0.1.219-aarch64-apple-darwin.tar.gz"
  sha256 "87a2518f8c6cc594a8c787315bc6d3ab3118b1bfff02cff4302a530bc1127414"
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
