class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.277/caelum-cli-v0.1.277-aarch64-apple-darwin.tar.gz"
  sha256 "1f7818331581dc9d6a3467bc9029fed7175bdba4ecad0484b686fab31743c2a1"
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
