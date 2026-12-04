class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.222/caelum-cli-v0.1.222-aarch64-apple-darwin.tar.gz"
  sha256 "fd89e992b3a6d40c92a6894f58e3381766f8d15298221eb2b0dbe9d750abbcc6"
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
