class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.250/caelum-cli-v0.1.250-aarch64-apple-darwin.tar.gz"
  sha256 "6244bb5fc4e1d3e675fce006ef71e1d15d238d6dd9ff2ec53f302d429dd4c8d8"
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
