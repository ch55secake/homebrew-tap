class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.360/caelum-cli-v0.1.360-aarch64-apple-darwin.tar.gz"
  sha256 "4c59f2c744c09d7113bc6cc7260235c20b9049a66eddb1937ebf564edbe59321"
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
