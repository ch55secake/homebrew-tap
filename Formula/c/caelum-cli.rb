class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.236/caelum-cli-v0.1.236-aarch64-apple-darwin.tar.gz"
  sha256 "3264699648cf0f6b87c4b13860157dedce071de4e22240bafafaf67b52c25ecf"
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
