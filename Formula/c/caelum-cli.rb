class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.384/caelum-cli-v0.1.384-aarch64-apple-darwin.tar.gz"
  sha256 "56a0a9f38f0109a2759d35aecc1b402b69b78ee85b704f737797f34bfa6e9b76"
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
