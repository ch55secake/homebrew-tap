class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.240/caelum-cli-v0.1.240-aarch64-apple-darwin.tar.gz"
  sha256 "318a5af156d13cab8cd6c0b4b195f3413c25e2bf010752cb18eccb3d85b2d7c8"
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
