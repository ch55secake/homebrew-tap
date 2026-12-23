class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.368/caelum-cli-v0.1.368-aarch64-apple-darwin.tar.gz"
  sha256 "b34eb4c08b69c55031020b4535b4d0bd0010977a2e70e9a2569154769356a045"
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
