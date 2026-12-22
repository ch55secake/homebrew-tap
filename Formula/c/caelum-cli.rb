class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.351/caelum-cli-v0.1.351-aarch64-apple-darwin.tar.gz"
  sha256 "07bf66f52fa4801b04681761aab4800eea37f0a367ec2af1fe552130ea251e33"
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
