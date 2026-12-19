class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.318/caelum-cli-v0.1.318-aarch64-apple-darwin.tar.gz"
  sha256 "356f918a4d2a4447062b72459f6a67227c5e76817d4997f090fa6e328fb850ee"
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
