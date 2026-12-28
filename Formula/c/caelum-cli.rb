class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.394/caelum-cli-v0.1.394-aarch64-apple-darwin.tar.gz"
  sha256 "fb9a3ec37996438647ab1c4fcd199539cc7b257894e7e511a3cd348f3a867773"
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
