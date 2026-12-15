class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.272/caelum-cli-v0.1.272-aarch64-apple-darwin.tar.gz"
  sha256 "6ce6f13876978a17a6da8197c75a38975780fecb1ffaa87e3fbff90f6dbf1f6f"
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
