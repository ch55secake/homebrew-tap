class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.333/caelum-cli-v0.1.333-aarch64-apple-darwin.tar.gz"
  sha256 "661d9fedda26b8d45b986dd8e8efbaf278e58a80c2a6384a23e1cb81c53cdd26"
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
