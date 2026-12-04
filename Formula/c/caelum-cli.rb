class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.217/caelum-cli-v0.1.217-aarch64-apple-darwin.tar.gz"
  sha256 "30448e5234038599f109ab62de5b620738d6dd69a84cc83ebe1ad2d0c5c22971"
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
