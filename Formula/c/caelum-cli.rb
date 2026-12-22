class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.353/caelum-cli-v0.1.353-aarch64-apple-darwin.tar.gz"
  sha256 "5f0aa977edfc57003b44b3ee5c0c0ce3cc54ac6a77c8431294b22f4598b212be"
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
