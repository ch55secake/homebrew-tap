class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.374/caelum-cli-v0.1.374-aarch64-apple-darwin.tar.gz"
  sha256 "f54c94bb8098e76ed3b5403f96f11ec31879200f038d49f7304da1dfc2888bc4"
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
