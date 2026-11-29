class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.202/caelum-cli-v0.1.202-aarch64-apple-darwin.tar.gz"
  sha256 "ed980ec37fd57b037379df6dd435d972b3b0649a5924a0c4a6455f5ae4cfa1c0"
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
