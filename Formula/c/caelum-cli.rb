class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.307/caelum-cli-v0.1.307-aarch64-apple-darwin.tar.gz"
  sha256 "fa8c1985a4341c5b3469843bd9f8d40b59fc891853fe1459ed40fea44691db76"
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
