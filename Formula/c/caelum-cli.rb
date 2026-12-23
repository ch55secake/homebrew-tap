class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.375/caelum-cli-v0.1.375-aarch64-apple-darwin.tar.gz"
  sha256 "f059c1ff61cdc9587e093d9020d5097e9226f45db05564ce6f5c0f77416394bb"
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
