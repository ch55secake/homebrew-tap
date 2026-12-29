class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.419/caelum-cli-v0.1.419-aarch64-apple-darwin.tar.gz"
  sha256 "6db1d8337fcb7df07940aa0d06c9a836970481c03b32ecdb940a58ba49504e07"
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
