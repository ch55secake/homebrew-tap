class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.221/caelum-cli-v0.1.221-aarch64-apple-darwin.tar.gz"
  sha256 "857ecf38592f2e259773fd8743103c031a1ef236efb0d5b86f9ae300ad1690c4"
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
