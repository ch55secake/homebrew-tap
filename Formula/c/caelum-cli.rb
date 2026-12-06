class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.239/caelum-cli-v0.1.239-aarch64-apple-darwin.tar.gz"
  sha256 "d1c026b93f3ea09851b45eef3cd25796325db34255fca6b9f2980c5b66751086"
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
