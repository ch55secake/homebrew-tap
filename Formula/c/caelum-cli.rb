class CaelumCli < Formula
  desc "Command-line interface for the Caelum coding workspace"
  homepage "https://github.com/caelurium/caelum"
  url "https://github.com/caelurium/caelum/releases/download/v0.1.327/caelum-cli-v0.1.327-aarch64-apple-darwin.tar.gz"
  sha256 "0cd5be1ba30c353559e750affa4c94d6277f1478b64f350034216a6b326a07fa"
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
