class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.378/caelum-cli-v0.1.378-aarch64-apple-darwin.tar.gz"
  sha256 "dde81f699df85b4b500a71cb05b7f81d6a7f556526f5d3d8eae06a33dedf7700"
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
