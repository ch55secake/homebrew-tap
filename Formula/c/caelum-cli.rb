class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.246/caelum-cli-v0.1.246-aarch64-apple-darwin.tar.gz"
  sha256 "22567fe4539f60cf4dd6da85deb327d6c7970c3ea8f21818a07e62a7db29b960"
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
