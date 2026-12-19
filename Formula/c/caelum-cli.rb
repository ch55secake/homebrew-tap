class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.309/caelum-cli-v0.1.309-aarch64-apple-darwin.tar.gz"
  sha256 "9f94c7074fb16e392db56b9d4e503f874a203d27ff5846337d7fb0ab188b7036"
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
