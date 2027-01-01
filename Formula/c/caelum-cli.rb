class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.429/caelum-cli-v0.1.429-aarch64-apple-darwin.tar.gz"
  sha256 "ee355fb82452df5bb42203ca64b7671c7e3fa5fd4963005636c9903dcac07b24"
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
