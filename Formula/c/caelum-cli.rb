class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.413/caelum-cli-v0.1.413-aarch64-apple-darwin.tar.gz"
  sha256 "351f68b76d05fc43b43806fdf95c7ebc287fd92f0b82938a64c8724a7d1f00c9"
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
