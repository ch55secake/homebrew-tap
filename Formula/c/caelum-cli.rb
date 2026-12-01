class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.210/caelum-cli-v0.1.210-aarch64-apple-darwin.tar.gz"
  sha256 "db623b1911af3d95171ca76e98b92c33e78355bb8485195db177166af35a4a0d"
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
