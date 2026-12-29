class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.402/caelum-cli-v0.1.402-aarch64-apple-darwin.tar.gz"
  sha256 "39f1110f36d7cd37a7fab0eae379c3ed0e657668b868646fc73f99cbd1451572"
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
