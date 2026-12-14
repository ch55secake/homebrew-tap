class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.264/caelum-cli-v0.1.264-aarch64-apple-darwin.tar.gz"
  sha256 "517c6057cc40a696fcec0d9b62d2a639849524ed40d07add63f6bbe818373779"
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
