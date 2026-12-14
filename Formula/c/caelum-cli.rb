class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.268/caelum-cli-v0.1.268-aarch64-apple-darwin.tar.gz"
  sha256 "348152bbb9c983d0e45d7618612f49ab5a8b4aeef0e5484a610dd09f70456257"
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
