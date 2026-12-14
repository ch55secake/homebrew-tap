class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.263/caelum-cli-v0.1.263-aarch64-apple-darwin.tar.gz"
  sha256 "23eeae7208a2ad6d31895b6c236d6a3b6c993570fc4609b975bc13e472693f14"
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
