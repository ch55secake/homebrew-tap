class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.252/caelum-cli-v0.1.252-aarch64-apple-darwin.tar.gz"
  sha256 "eb798e1e2bdccc6c70e1b80fd98495e5ac6697680efec164611d785f54b62972"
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
