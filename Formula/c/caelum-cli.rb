class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.308/caelum-cli-v0.1.308-aarch64-apple-darwin.tar.gz"
  sha256 "1bac62b99815aa708b305dc2038180074a885982a7c5209f122b62f937f49092"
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
