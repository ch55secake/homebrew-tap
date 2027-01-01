class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.430/caelum-cli-v0.1.430-aarch64-apple-darwin.tar.gz"
  sha256 "0874a0765b50fa93216ac0ca36293e5e64e231dad218f1f327c43c2cc4e6642d"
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
