class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.293/caelum-cli-v0.1.293-aarch64-apple-darwin.tar.gz"
  sha256 "2bbfe9246efe6b13ef1a68f4ed8fcd3d8e221c1bcf57c59e5e2c13b21e68ff88"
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
