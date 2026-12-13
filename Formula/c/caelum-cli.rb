class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.255/caelum-cli-v0.1.255-aarch64-apple-darwin.tar.gz"
  sha256 "195d928ad86bb46acda4bccb8107f0a69bae4507990c8e8c2121092c79383dc2"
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
