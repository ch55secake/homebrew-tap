class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.371/caelum-cli-v0.1.371-aarch64-apple-darwin.tar.gz"
  sha256 "4a4185ee031fa16036198b7a6a52d9b391f2058bec60dd02c27d4e00815a0cdb"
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
