class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.414/caelum-cli-v0.1.414-aarch64-apple-darwin.tar.gz"
  sha256 "acc252f564d08b349aa5eac7a6c6211e296e3e32baa9e9c36081f32642d10f1a"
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
