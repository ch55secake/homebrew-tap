class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.251/caelum-cli-v0.1.251-aarch64-apple-darwin.tar.gz"
  sha256 "cb018da14499188a55708f855a2a8f986bc557c9f0c6ca9b6bf5642f7bf86828"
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
