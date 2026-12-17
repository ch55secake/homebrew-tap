class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.287/caelum-cli-v0.1.287-aarch64-apple-darwin.tar.gz"
  sha256 "21503fcae9cfb5e32cdf9e97030f917b058c17eb77a63f495967a88246836ff0"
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
