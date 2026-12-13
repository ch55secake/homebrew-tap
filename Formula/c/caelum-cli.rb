class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.259/caelum-cli-v0.1.259-aarch64-apple-darwin.tar.gz"
  sha256 "7b38047b9c7ecb789b8b56d82a07ed92c59c69624f0ed81aba317c5dc92db593"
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
