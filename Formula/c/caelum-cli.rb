class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.289/caelum-cli-v0.1.289-aarch64-apple-darwin.tar.gz"
  sha256 "98fde013927b1c7fa7844f7ad6a93b7baa14b8621fcd7db737b656c68027ca37"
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
