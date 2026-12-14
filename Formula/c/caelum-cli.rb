class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.270/caelum-cli-v0.1.270-aarch64-apple-darwin.tar.gz"
  sha256 "a7ba31e228a324a823d8c7e91c257d4c06f5c51a3ac07c024f906315db5d748a"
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
