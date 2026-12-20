class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.335/caelum-cli-v0.1.335-aarch64-apple-darwin.tar.gz"
  sha256 "ebb907ddfc8a33a103630ca361889f81e92e32d29ce3f86928421632aa264c8e"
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
