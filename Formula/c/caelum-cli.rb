class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.299/caelum-cli-v0.1.299-aarch64-apple-darwin.tar.gz"
  sha256 "2ae7c8f3ea86e0514b7d6d50e6711e8efd13d1cab777473c36524ffcd2f24661"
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
