class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.235/caelum-cli-v0.1.235-aarch64-apple-darwin.tar.gz"
  sha256 "282e8e61239dfdfe6d864335308c3edfb44a8115806aafaa10656471833944db"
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
