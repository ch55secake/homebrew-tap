class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.364/caelum-cli-v0.1.364-aarch64-apple-darwin.tar.gz"
  sha256 "6aa1b89d15306adebac206f4c6179a4ff28b8dfc087ec7245f1755ed8b5804d2"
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
